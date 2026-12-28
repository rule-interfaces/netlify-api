public import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path {
    public struct Sites: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var sites: Netlify.Path.Sites { .init(contract: contract) }
}

extension Netlify.Path.Sites {
    public func list(name: String? = nil, filter: NetlifyContracts1.Sites.Request.ListQuery.Filter? = nil, page: Int32? = nil, perPage: Int32? = nil) async throws(Netlify.Failure) -> [Netlify.Site] {
        try await self.contract.sites.list(NetlifyContracts1.Sites.Request.ListQuery(name: name, filter: filter, page: page, perPage: perPage))
    }

    public func create(_ query: NetlifyContracts1.Sites.Request.CreateQuery, _ request: NetlifyContracts1.Sites.Request.Create) async throws(Netlify.Failure) -> Netlify.Site {
        try await self.contract.sites.create(query, request)
    }
}
