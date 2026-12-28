public import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Builds: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var builds: Netlify.Path.Site.Builds { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Builds {
    public func list(sha: String? = nil, page: Int32? = nil, perPage: Int32? = nil) async throws(Netlify.Failure) -> [Netlify.Build] {
        try await self.contract.sites.builds.list(siteId: self.siteId, NetlifyContracts1.Sites.Builds.Request.ListQuery(sha: sha, page: page, perPage: perPage))
    }

    public func create(_ query: NetlifyContracts1.Sites.Builds.Request.CreateQuery, _ request: NetlifyContracts1.Sites.Builds.Request.Create) async throws(Netlify.Failure) -> Netlify.Build {
        try await self.contract.sites.builds.create(siteId: self.siteId, query, request)
    }
}
