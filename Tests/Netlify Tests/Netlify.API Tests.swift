import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Netlify
import Netlify_Test_Support
import Testing

@Suite struct `Netlify.API Tests` {}

extension `Netlify.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> Netlify.Path {
        Netlify.Path(
            Netlify.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test(
        arguments: [
            (#"{"code":404,"message":"Not Found"}"#, nil, "Not Found"),
            (#"{"code":429,"message":"Too many","error_code":"rate_limited"}"#, "rate_limited", "Too many"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Netlify's words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let netlify = Self.answering(.notFound, body)

        await #expect(throws: Netlify.Failure.refused(.notFound, code: code, reason: reason)) {
            _ = try await netlify.site("site_1").get()
        }
    }

    @Test
    func `a call that does not reach Netlify fails as unreachable`() async {
        struct Offline: Swift.Error {}
        let netlify = Netlify.Path(Netlify.API(sending: { _ in throw Offline() }))

        await #expect(throws: Netlify.Failure.unreachable) {
            _ = try await netlify.site("site_1").get()
        }
    }

    @Test
    func `a reply that is not the site asked for fails as unreadable`() async {
        let netlify = Self.answering(.ok, "not JSON")

        await #expect(throws: Netlify.Failure.unreadable) {
            _ = try await netlify.site("site_1").get()
        }
    }

    @Test
    func `a token made from a string is written as that string`() {
        let text = Swift.String(repeating: "t", count: 3)

        #expect(Netlify.Token(text).description == text)
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Netlify.Failure.refused(.badRequest, code: "bad_state", reason: "no")
        var response = HTTP.Router.Response(status: .ok)
        try Netlify.Failure.refusal.serialize(failure, into: &response)

        #expect(try Netlify.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `the variables of one site are asked for under the base path once`() async throws {
        let netlify = Netlify.Path(
            Netlify.API(sending: { request in
                guard request.target.reference == "/api/v1/sites/site_1/env" else { return HTTP.Router.Response(status: .notFound) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"[{"key":"A"}]"#.utf8.map(Byte.init(bitPattern:)))
            })
        )

        #expect(try await netlify.site("site_1").env.list().map(\.key) == ["A"])
    }

    @Test
    func `the digests of a deploy's files are sent by path`() async throws {
        let netlify = Netlify.Path(
            Netlify.API(sending: { request in
                guard Self.text(request.content) == #"{"files":{"/index.html":"907d14fb3af2b0d4f18c2d46abe8bedce17367bd"}}"# else {
                    return HTTP.Router.Response(status: .badRequest)
                }
                return HTTP.Router.Response(
                    status: .ok,
                    headers: [],
                    content: #"{"id":"deploy_1","required":["907d14fb3af2b0d4f18c2d46abe8bedce17367bd"],"review_id":12}"#.utf8.map(Byte.init(bitPattern:))
                )
            })
        )
        let deploy = try await netlify.site("site_1").deploys.create(.init(), .init(files: ["/index.html": "907d14fb3af2b0d4f18c2d46abe8bedce17367bd"]))

        #expect(deploy.required == ["907d14fb3af2b0d4f18c2d46abe8bedce17367bd"])
        #expect(deploy.reviewId == 12)
    }

    @Test(arguments: [
        (Netlify.API.Call.sites(.get(.init(siteId: "site_1", .init()))), "/api/v1/sites/site_1"),
        (Netlify.API.Call.user(.get(.init())), "/api/v1/user"),
    ])
    func `calls are each read back`(call: Netlify.API.Call, reference: Swift.String) throws {
        #expect(try Netlify.API.router.request(for: call).target.reference == reference)
        #expect(try Netlify.API.Laws.reads(call))
    }
}
