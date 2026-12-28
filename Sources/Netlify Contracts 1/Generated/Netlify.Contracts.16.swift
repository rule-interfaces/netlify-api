public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enable: Enable.Interface, Sendable {
        public protocol Interface {
            func run(siteId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.Enable: HTTP.Interface {}

extension NetlifyContracts1.Sites.Enable.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "enable"
    }
}
