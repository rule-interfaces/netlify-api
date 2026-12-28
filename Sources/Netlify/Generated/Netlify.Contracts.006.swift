import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct Purge: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var purge: Netlify.Path.Purge { .init(contract: contract) }
}

extension Netlify.Path.Purge {
    public func create(siteId: String? = nil, siteSlug: String? = nil, cacheTags: [String]? = nil) async throws(Netlify.Failure) {
        try await self.contract.purge.create(NetlifyContracts2.Purge.Request.Create(siteId: siteId, siteSlug: siteSlug, cacheTags: cacheTags))
    }
}
