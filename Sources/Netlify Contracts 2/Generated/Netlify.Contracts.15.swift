public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts2.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Netlify.Failure) -> [Netlify.BuildStatus]
        }
    }
}

extension NetlifyContracts2.Builds.Status: HTTP.Interface {}

extension NetlifyContracts2.Builds.Status.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1"
        \.accountId
        "builds/status"
    }
}
