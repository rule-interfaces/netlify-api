import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Database {
    public struct Snapshot: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site.Database {
    public var snapshot: Netlify.Path.Site.Database.Snapshot { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Database.Snapshot {
    public func create(branchId: String? = nil, name: String? = nil, metadata: Netlify.DatabaseSnapshotMetadata? = nil) async throws(Netlify.Failure) -> Netlify.DatabaseSnapshot {
        try await self.contract.sites.database.snapshot.create(siteId: self.siteId, NetlifyContracts1.Sites.Database.Snapshot.Request.Create(branchId: branchId, name: name, metadata: metadata))
    }
}
