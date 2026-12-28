import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct DeployedBranches: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var deployedBranches: Netlify.Path.Site.DeployedBranches { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.DeployedBranches {
    public func list() async throws(Netlify.Failure) -> [Netlify.DeployedBranch] { try await self.contract.sites.deployedBranches.list(siteId: self.siteId) }
}
