public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forms: Forms.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String) async throws(Netlify.Failure) -> [Netlify.Form]
            func delete(siteId: String, formId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.Forms: HTTP.Interface {}

extension NetlifyContracts1.Sites.Forms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "forms"
    }
}

extension NetlifyContracts1.Sites.Forms.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "forms"
        \.formId
    }
}
