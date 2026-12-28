#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Netlify
    import Netlify_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Netlify Tests` {}

    extension `Netlify Tests` {
        @Test
        func `the client uploads a file of a deploy as its bytes, with the access token`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"file_1","path":"/css/main.css","size":6}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Netlify.client(at: Netlify.origin(), token: "nfp_test", over: network)
            let content = "body{}".utf8.map(Byte.init(bitPattern:))
            let file = try await Netlify.Path(Netlify.API(over: client)).deploy("deploy_1").file("css/main.css").upload(.init(size: 6), content)
            let request = try #require(asked.withLock { $0.first })

            #expect(file.path == "/css/main.css")
            #expect(request.method == .put)
            #expect(request.target.reference == "https://api.netlify.com/api/v1/deploys/deploy_1/files/css/main.css?size=6")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer nfp_test"])
            #expect(request.headers[.contentType].map(\.text) == ["application/octet-stream"])
            #expect(request.content == content)
        }

        @Test
        func `the client sends a whole site as a ZIP file`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"deploy_1","state":"uploaded"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Netlify.client(at: Netlify.origin(), token: "nfp_test", over: network)
            let zip = "PK".utf8.map(Byte.init(bitPattern:))
            let deploy = try await Netlify.Path(Netlify.API(over: client)).site("site_1").deploys.createZip(.init(), zip)
            let request = try #require(asked.withLock { $0.first })

            #expect(deploy.id == "deploy_1")
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.netlify.com/api/v1/sites/site_1/deploys")
            #expect(request.headers[.contentType].map(\.text) == ["application/zip"])
            #expect(request.content == zip)
        }
    }
#endif
