import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Database {
    public struct SnapshotStep: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let snapshotId: String
    }
}

extension Netlify.Path.Site.Database {
    public func snapshot(_ snapshotId: String) -> Netlify.Path.Site.Database.SnapshotStep { .init(contract: contract, siteId: siteId, snapshotId: snapshotId) }
}

extension Netlify.Path.Site.Database.SnapshotStep {
    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.database.snapshot.delete(siteId: self.siteId, snapshotId: self.snapshotId) }

    public func restore(branchId: String? = nil) async throws(Netlify.Failure) {
        try await self.contract.sites.database.snapshot.restore(siteId: self.siteId, snapshotId: self.snapshotId, NetlifyContracts1.Sites.Database.Snapshot.Request.Restore(branchId: branchId))
    }
}
