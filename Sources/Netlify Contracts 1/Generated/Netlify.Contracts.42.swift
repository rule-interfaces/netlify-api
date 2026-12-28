public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts1.Sites.Database {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshot: Snapshot.Interface, Sendable {
        public protocol Interface {
            func create(siteId: String, _ request: NetlifyContracts1.Sites.Database.Snapshot.Request.Create) async throws(Netlify.Failure) -> Netlify.DatabaseSnapshot
            func delete(siteId: String, snapshotId: String) async throws(Netlify.Failure)
            func restore(siteId: String, snapshotId: String, _ request: NetlifyContracts1.Sites.Database.Snapshot.Request.Restore) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.Database.Snapshot: HTTP.Interface {}

extension NetlifyContracts1.Sites.Database.Snapshot.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "database/snapshot"
        HTTP.Body.json(NetlifyContracts1.Sites.Database.Snapshot.Request.Create.self)
    }
}

extension NetlifyContracts1.Sites.Database.Snapshot.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "database/snapshot"
        \.snapshotId
    }
}

extension NetlifyContracts1.Sites.Database.Snapshot.Restore: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "database/snapshot"
        \.snapshotId
        "restore"
        HTTP.Body.json(NetlifyContracts1.Sites.Database.Snapshot.Request.Restore.self)
    }
}

extension NetlifyContracts1.Sites.Database.Snapshot {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Database.Snapshot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var branchId: String?
        public var name: String?
        public var metadata: Netlify.DatabaseSnapshotMetadata?

        public init(branchId: String? = nil, name: String? = nil, metadata: Netlify.DatabaseSnapshotMetadata? = nil) {
            self.branchId = branchId
            self.name = name
            self.metadata = metadata
        }
    }
}

extension NetlifyContracts1.Sites.Database.Snapshot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var branchId: String?

        public init(branchId: String? = nil) {
            self.branchId = branchId
        }
    }
}
