public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Oauth {
    public struct Tickets: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path.Oauth {
    public var tickets: Netlify.Path.Oauth.Tickets { .init(contract: contract) }
}

extension Netlify.Path.Oauth.Tickets {
    public func create(_ query: NetlifyContracts2.Oauth.Tickets.Request.CreateQuery, _ request: NetlifyContracts2.Oauth.Tickets.Request.Create) async throws(Netlify.Failure) -> Netlify.Ticket {
        try await self.contract.oauth.tickets.create(query, request)
    }
}
