import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Assets: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var assets: Netlify.Path.Site.Assets { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Assets {
    public func list() async throws(Netlify.Failure) -> [Netlify.Asset] { try await self.contract.sites.assets.list(siteId: self.siteId) }

    public func create(name: String, size: Int64, contentType: String, visibility: String? = nil) async throws(Netlify.Failure) -> Netlify.AssetSignature {
        try await self.contract.sites.assets.create(siteId: self.siteId, NetlifyContracts1.Sites.Assets.Request.CreateQuery(name: name, size: size, contentType: contentType, visibility: visibility))
    }
}
