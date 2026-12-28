public import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Team {
    public struct Sites: Sendable {
        package let contract: NetlifyContracts.API
        package let accountSlug: String
    }
}

extension Netlify.Path.Team {
    public var sites: Netlify.Path.Team.Sites { .init(contract: contract, accountSlug: accountSlug) }
}

extension Netlify.Path.Team.Sites {
    public func list(name: String? = nil, page: Int32? = nil, perPage: Int32? = nil) async throws(Netlify.Failure) -> [Netlify.Site] {
        try await self.contract.sites.list(accountSlug: self.accountSlug, NetlifyContracts1.Sites.Request.ListAccountSlugQuery(name: name, page: page, perPage: perPage))
    }

    public func createInTeam(_ query: NetlifyContracts1.Sites.Request.CreateInTeamQuery, _ request: NetlifyContracts1.Sites.Request.CreateInTeam) async throws(Netlify.Failure) -> Netlify.Site {
        try await self.contract.sites.createInTeam(accountSlug: self.accountSlug, query, request)
    }
}
