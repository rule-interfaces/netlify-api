import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Functions: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var functions: Netlify.Path.Site.Functions { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Functions {
    public func list(filter: String? = nil) async throws(Netlify.Failure) -> [Netlify.SiteFunction] {
        try await self.contract.sites.functions.list(siteId: self.siteId, NetlifyContracts1.Sites.Functions.Request.ListQuery(filter: filter))
    }
}
