public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites.Identity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var lookup: NetlifyContracts1.Sites.Identity.Users.Lookup { get }
            func get(siteId: String, identityId: String, userId: String) async throws(Netlify.Failure) -> Netlify.IdentityUser
        }
    }
}

extension NetlifyContracts1.Sites.Identity.Users: HTTP.Interface {}

extension NetlifyContracts1.Sites.Identity.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "identity"
        \.identityId
        "users"
        \.userId
    }
}
