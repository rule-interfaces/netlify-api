import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Asset: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let assetId: String
    }
}

extension Netlify.Path.Site {
    public func asset(_ assetId: String) -> Netlify.Path.Site.Asset { .init(contract: contract, siteId: siteId, assetId: assetId) }
}

extension Netlify.Path.Site.Asset {
    public func get() async throws(Netlify.Failure) -> Netlify.Asset { try await self.contract.sites.assets.get(siteId: self.siteId, assetId: self.assetId) }

    public func update(state: String) async throws(Netlify.Failure) -> Netlify.Asset {
        try await self.contract.sites.assets.update(siteId: self.siteId, assetId: self.assetId, NetlifyContracts1.Sites.Assets.Request.UpdateQuery(state: state))
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.assets.delete(siteId: self.siteId, assetId: self.assetId) }
}
