public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceInstances: ServiceInstances.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String) async throws(Netlify.Failure) -> [Netlify.ServiceInstance]
        }
    }
}

extension NetlifyContracts1.Sites.ServiceInstances: HTTP.Interface {}

extension NetlifyContracts1.Sites.ServiceInstances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "service-instances"
    }
}
