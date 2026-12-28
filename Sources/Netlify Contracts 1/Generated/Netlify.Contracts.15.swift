public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UnlinkRepo: UnlinkRepo.Interface, Sendable {
        public protocol Interface {
            func run(siteId: String) async throws(Netlify.Failure) -> Netlify.Site
        }
    }
}

extension NetlifyContracts1.Sites.UnlinkRepo: HTTP.Interface {}

extension NetlifyContracts1.Sites.UnlinkRepo.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "unlink_repo"
    }
}
