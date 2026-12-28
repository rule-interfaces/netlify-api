public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts1.Sites.Identity.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lookup: Lookup.Interface, Sendable {
        public protocol Interface {
            func create(siteId: String, identityId: String, _ request: NetlifyContracts1.Sites.Identity.Users.Lookup.Request.Create) async throws(Netlify.Failure) -> Netlify.IdentityUser
        }
    }
}

extension NetlifyContracts1.Sites.Identity.Users.Lookup: HTTP.Interface {}

extension NetlifyContracts1.Sites.Identity.Users.Lookup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "identity"
        \.identityId
        "users/lookup"
        HTTP.Body.json(NetlifyContracts1.Sites.Identity.Users.Lookup.Request.Create.self)
    }
}

extension NetlifyContracts1.Sites.Identity.Users.Lookup {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Identity.Users.Lookup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
