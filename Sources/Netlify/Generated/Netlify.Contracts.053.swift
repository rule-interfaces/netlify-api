public import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct DevServerHooks: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var devServerHooks: Netlify.Path.Site.DevServerHooks { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.DevServerHooks {
    public func list() async throws(Netlify.Failure) -> [Netlify.DevServerHook] { try await self.contract.sites.devServerHooks.list(siteId: self.siteId) }

    public func create(
        title: String? = nil,
        branch: String? = nil,
        type: NetlifyContracts1.Sites.DevServerHooks.Request.Create.TypeValue? = nil
    ) async throws(Netlify.Failure) -> Netlify.DevServerHook {
        try await self.contract.sites.devServerHooks.create(siteId: self.siteId, NetlifyContracts1.Sites.DevServerHooks.Request.Create(title: title, branch: branch, type: type))
    }
}
