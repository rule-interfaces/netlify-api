import Byte
import HTTP
import Netlify
import Netlify_Test_Support
import Testing

@Suite struct `Netlify.API.Laws Tests` {}

extension `Netlify.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Netlify.API.Call = .deploys(.get(.init(deployId: "deploy_1")))
        let api = Netlify.API(sending: { request in
            guard request.target.reference == "/api/v1/deploys/deploy_1" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"deploy_1"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Netlify.API.router.request(for: call).target.reference == "/api/v1/deploys/deploy_1")
        #expect(try Netlify.API.Laws.reads(call))
        #expect(try await Netlify.Path(api).deploy("deploy_1").get().id == "deploy_1")
    }
}
