import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Database {
    public struct Migration: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let name: String
    }
}

extension Netlify.Path.Site.Database {
    public func migration(_ name: String) -> Netlify.Path.Site.Database.Migration { .init(contract: contract, siteId: siteId, name: name) }
}

extension Netlify.Path.Site.Database.Migration {
    public func get(branch: String? = nil) async throws(Netlify.Failure) -> Netlify.DatabaseMigrationDetail {
        try await self.contract.sites.database.migrations.get(siteId: self.siteId, name: self.name, NetlifyContracts1.Sites.Database.Migrations.Request.GetSiteIdNameQuery(branch: branch))
    }
}
