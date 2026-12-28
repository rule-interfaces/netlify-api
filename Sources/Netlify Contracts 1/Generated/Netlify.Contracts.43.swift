public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites.Database {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func get(siteId: String) async throws(Netlify.Failure) -> Netlify.DatabaseSnapshotsResponse
        }
    }
}

extension NetlifyContracts1.Sites.Database.Snapshots: HTTP.Interface {}

extension NetlifyContracts1.Sites.Database.Snapshots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "database/snapshots"
    }
}
