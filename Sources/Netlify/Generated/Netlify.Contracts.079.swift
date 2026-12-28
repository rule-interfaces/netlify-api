import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Plugin: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let package: String
    }
}

extension Netlify.Path.Site {
    public func plugin(_ package: String) -> Netlify.Path.Site.Plugin { .init(contract: contract, siteId: siteId, package: package) }
}

extension Netlify.Path.Site.Plugin {
    public func update(pinnedVersion: String? = nil) async throws(Netlify.Failure) -> Netlify.Plugin {
        try await self.contract.sites.plugins.update(siteId: self.siteId, package: self.package, NetlifyContracts1.Sites.Plugins.Request.Update(pinnedVersion: pinnedVersion))
    }
}
