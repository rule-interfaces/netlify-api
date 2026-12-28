public import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Deploy: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let deployId: String
    }
}

extension Netlify.Path.Site {
    public func deploy(_ deployId: String) -> Netlify.Path.Site.Deploy { .init(contract: contract, siteId: siteId, deployId: deployId) }
}

extension Netlify.Path.Site.Deploy {
    public func get() async throws(Netlify.Failure) -> Netlify.Deploy { try await self.contract.sites.deploys.get(siteId: self.siteId, deployId: self.deployId) }

    public func update(_ query: NetlifyContracts1.Sites.Deploys.Request.UpdateQuery, _ request: NetlifyContracts1.Sites.Deploys.Request.Update) async throws(Netlify.Failure) -> Netlify.Deploy {
        try await self.contract.sites.deploys.update(siteId: self.siteId, deployId: self.deployId, query, request)
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.deploys.delete(siteId: self.siteId, deployId: self.deployId) }

    public func restore() async throws(Netlify.Failure) -> Netlify.Deploy { try await self.contract.sites.deploys.restore(siteId: self.siteId, deployId: self.deployId) }
}
