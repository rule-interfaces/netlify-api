public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeployKeys: DeployKeys.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Netlify.Failure) -> [Netlify.DeployKey]
            func create() async throws(Netlify.Failure) -> Netlify.DeployKey
            func get(keyId: String) async throws(Netlify.Failure) -> Netlify.DeployKey
            func delete(keyId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts2.DeployKeys: HTTP.Interface {}

extension NetlifyContracts2.DeployKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/deploy_keys"
    }
}

extension NetlifyContracts2.DeployKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/deploy_keys"
    }
}

extension NetlifyContracts2.DeployKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/deploy_keys"
        \.keyId
    }
}

extension NetlifyContracts2.DeployKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/deploy_keys"
        \.keyId
    }
}
