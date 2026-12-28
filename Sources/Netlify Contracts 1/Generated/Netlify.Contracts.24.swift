public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            func create(siteId: String, addon: String, _ request: JSON) async throws(Netlify.Failure) -> Netlify.ServiceInstance
            func get(siteId: String, addon: String, instanceId: String) async throws(Netlify.Failure) -> Netlify.ServiceInstance
            func update(siteId: String, addon: String, instanceId: String, _ request: JSON) async throws(Netlify.Failure)
            func delete(siteId: String, addon: String, instanceId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.Services.Instances: HTTP.Interface {}

extension NetlifyContracts1.Sites.Services.Instances.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "services"
        \.addon
        "instances"
        HTTP.Body.json(JSON.self)
    }
}

extension NetlifyContracts1.Sites.Services.Instances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "services"
        \.addon
        "instances"
        \.instanceId
    }
}

extension NetlifyContracts1.Sites.Services.Instances.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "services"
        \.addon
        "instances"
        \.instanceId
        HTTP.Body.json(JSON.self)
    }
}

extension NetlifyContracts1.Sites.Services.Instances.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "services"
        \.addon
        "instances"
        \.instanceId
    }
}
