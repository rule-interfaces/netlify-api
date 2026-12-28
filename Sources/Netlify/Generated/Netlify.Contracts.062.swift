import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Database {
    public struct Migrations: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site.Database {
    public var migrations: Netlify.Path.Site.Database.Migrations { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Database.Migrations {
    public func get(branch: String? = nil) async throws(Netlify.Failure) -> Netlify.ListDatabaseMigrationsResponse {
        try await self.contract.sites.database.migrations.get(siteId: self.siteId, NetlifyContracts1.Sites.Database.Migrations.Request.GetSiteIdQuery(branch: branch))
    }
}
