import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Oauth {
    public struct Ticket: Sendable {
        package let contract: NetlifyContracts.API
        package let ticketId: String
    }
}

extension Netlify.Path.Oauth {
    public func ticket(_ ticketId: String) -> Netlify.Path.Oauth.Ticket { .init(contract: contract, ticketId: ticketId) }
}

extension Netlify.Path.Oauth.Ticket {
    public func get() async throws(Netlify.Failure) -> Netlify.Ticket { try await self.contract.oauth.tickets.get(ticketId: self.ticketId) }

    public func exchange() async throws(Netlify.Failure) -> Netlify.AccessToken { try await self.contract.oauth.tickets.exchange(ticketId: self.ticketId) }
}
