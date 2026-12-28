import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct BuildHooks: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var buildHooks: Netlify.Path.Site.BuildHooks { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.BuildHooks {
    public func list() async throws(Netlify.Failure) -> [Netlify.BuildHook] { try await self.contract.sites.buildHooks.list(siteId: self.siteId) }

    public func create(title: String? = nil, branch: String? = nil) async throws(Netlify.Failure) -> Netlify.BuildHook {
        try await self.contract.sites.buildHooks.create(siteId: self.siteId, NetlifyContracts1.Sites.BuildHooks.Request.Create(title: title, branch: branch))
    }
}
