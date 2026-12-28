import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Database.Compute {
    public struct Settings: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site.Database.Compute {
    public var settings: Netlify.Path.Site.Database.Compute.Settings { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Database.Compute.Settings {
    public func get() async throws(Netlify.Failure) -> Netlify.DatabaseComputeSettings { try await self.contract.sites.database.compute.settings.get(siteId: self.siteId) }

    public func replace(minCu: Double? = nil, maxCu: Double? = nil, sleepTimeoutSeconds: Int64? = nil) async throws(Netlify.Failure) -> Netlify.DatabaseComputeSettings {
        try await self.contract.sites.database.compute.settings.replace(
            siteId: self.siteId,
            NetlifyContracts1.Sites.Database.Compute.Settings.Request.Replace(minCu: minCu, maxCu: maxCu, sleepTimeoutSeconds: sleepTimeoutSeconds)
        )
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.database.compute.settings.delete(siteId: self.siteId) }
}
