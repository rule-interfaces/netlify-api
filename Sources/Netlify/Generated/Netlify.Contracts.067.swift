import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Database.BranchStep.Compute {
    public struct Settings: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let branchId: String
    }
}

extension Netlify.Path.Site.Database.BranchStep.Compute {
    public var settings: Netlify.Path.Site.Database.BranchStep.Compute.Settings { .init(contract: contract, siteId: siteId, branchId: branchId) }
}

extension Netlify.Path.Site.Database.BranchStep.Compute.Settings {
    public func replace(minCu: Double? = nil, maxCu: Double? = nil, sleepTimeoutSeconds: Int64? = nil) async throws(Netlify.Failure) -> Netlify.DatabaseComputeSettings {
        try await self.contract.sites.database.branch.compute.settings.replace(
            siteId: self.siteId,
            branchId: self.branchId,
            NetlifyContracts1.Sites.Database.Branch.Compute.Settings.Request.Replace(minCu: minCu, maxCu: maxCu, sleepTimeoutSeconds: sleepTimeoutSeconds)
        )
    }
}
