public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Team {
    public struct Members: Sendable {
        package let contract: NetlifyContracts.API
        package let accountSlug: String
    }
}

extension Netlify.Path.Team {
    public var members: Netlify.Path.Team.Members { .init(contract: contract, accountSlug: accountSlug) }
}

extension Netlify.Path.Team.Members {
    public func list() async throws(Netlify.Failure) -> [Netlify.Member] { try await self.contract.members.list(accountSlug: self.accountSlug) }

    public func create(role: NetlifyContracts2.Members.Request.Create.Role? = nil, email: String? = nil) async throws(Netlify.Failure) -> [Netlify.Member] {
        try await self.contract.members.create(accountSlug: self.accountSlug, NetlifyContracts2.Members.Request.Create(role: role, email: email))
    }
}
