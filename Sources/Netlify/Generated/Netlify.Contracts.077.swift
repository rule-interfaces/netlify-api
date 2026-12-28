import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct BuildHook: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let id: String
    }
}

extension Netlify.Path.Site {
    public func buildHook(_ id: String) -> Netlify.Path.Site.BuildHook { .init(contract: contract, siteId: siteId, id: id) }
}

extension Netlify.Path.Site.BuildHook {
    public func get() async throws(Netlify.Failure) -> Netlify.BuildHook { try await self.contract.sites.buildHooks.get(siteId: self.siteId, id: self.id) }

    public func update(title: String? = nil, branch: String? = nil) async throws(Netlify.Failure) {
        try await self.contract.sites.buildHooks.update(siteId: self.siteId, id: self.id, NetlifyContracts1.Sites.BuildHooks.Request.Update(title: title, branch: branch))
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.buildHooks.delete(siteId: self.siteId, id: self.id) }
}
