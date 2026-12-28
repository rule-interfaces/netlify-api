public import Netlify_Types

extension Netlify.Path.Site.Database.BranchStep {
    public struct Compute: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let branchId: String
    }
}

extension Netlify.Path.Site.Database.BranchStep {
    public var compute: Netlify.Path.Site.Database.BranchStep.Compute { .init(contract: contract, siteId: siteId, branchId: branchId) }
}
