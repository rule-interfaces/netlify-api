#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Netlify
    import Netlify_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin of Netlify`() {
            Self.record("Netlify.origin()", expected: 1) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Netlify.origin())
                } catch {}
            }
        }

        @Test
        func `Client with the access token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.netlify.com")
            let token: Netlify.Token = "nfp_test"
            Self.record("Netlify.client(at:token:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Netlify.client(at: origin, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
