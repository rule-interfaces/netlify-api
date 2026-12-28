public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts2.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Manifest: Manifest.Interface, Sendable {
        public protocol Interface {
            func get(addonName: String) async throws(Netlify.Failure) -> JSON
        }
    }
}

extension NetlifyContracts2.Services.Manifest: HTTP.Interface {}

extension NetlifyContracts2.Services.Manifest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/services"
        \.addonName
        "manifest"
    }
}
