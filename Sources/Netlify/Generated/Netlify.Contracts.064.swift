import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Database {
    public struct Snapshots: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site.Database {
    public var snapshots: Netlify.Path.Site.Database.Snapshots { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Database.Snapshots {
    public func get() async throws(Netlify.Failure) -> Netlify.DatabaseSnapshotsResponse { try await self.contract.sites.database.snapshots.get(siteId: self.siteId) }
}
