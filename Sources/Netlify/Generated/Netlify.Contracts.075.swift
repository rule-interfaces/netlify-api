import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Asset {
    public struct PublicSignature: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let assetId: String
    }
}

extension Netlify.Path.Site.Asset {
    public var publicSignature: Netlify.Path.Site.Asset.PublicSignature { .init(contract: contract, siteId: siteId, assetId: assetId) }
}

extension Netlify.Path.Site.Asset.PublicSignature {
    public func get() async throws(Netlify.Failure) -> Netlify.AssetPublicSignature { try await self.contract.sites.assets.publicSignature.get(siteId: self.siteId, assetId: self.assetId) }
}
