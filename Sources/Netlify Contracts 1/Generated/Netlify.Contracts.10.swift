public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(siteId: String) async throws(Netlify.Failure) -> JSON
            func update(siteId: String, _ request: JSON) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.Metadata: HTTP.Interface {}

extension NetlifyContracts1.Sites.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "metadata"
    }
}

extension NetlifyContracts1.Sites.Metadata.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "metadata"
        HTTP.Body.json(JSON.self)
    }
}
