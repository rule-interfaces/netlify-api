public import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct DevServerHook: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let id: String
    }
}

extension Netlify.Path.Site {
    public func devServerHook(_ id: String) -> Netlify.Path.Site.DevServerHook { .init(contract: contract, siteId: siteId, id: id) }
}

extension Netlify.Path.Site.DevServerHook {
    public func get() async throws(Netlify.Failure) -> Netlify.DevServerHook { try await self.contract.sites.devServerHooks.get(siteId: self.siteId, id: self.id) }

    public func update(title: String? = nil, branch: String? = nil, type: NetlifyContracts1.Sites.DevServerHooks.Request.Update.TypeValue? = nil) async throws(Netlify.Failure) {
        try await self.contract.sites.devServerHooks.update(siteId: self.siteId, id: self.id, NetlifyContracts1.Sites.DevServerHooks.Request.Update(title: title, branch: branch, type: type))
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.devServerHooks.delete(siteId: self.siteId, id: self.id) }
}
