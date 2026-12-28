import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Database {
    public struct MigrationsStep: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let deployId: String
    }
}

extension Netlify.Path.Site.Database {
    public func migrations(_ deployId: String) -> Netlify.Path.Site.Database.MigrationsStep { .init(contract: contract, siteId: siteId, deployId: deployId) }
}

extension Netlify.Path.Site.Database.MigrationsStep {
    public func run(dryRun: Bool? = nil) async throws(Netlify.Failure) {
        try await self.contract.sites.database.migrations.run(siteId: self.siteId, deployId: self.deployId, NetlifyContracts1.Sites.Database.Migrations.Request.Run(dryRun: dryRun))
    }
}
