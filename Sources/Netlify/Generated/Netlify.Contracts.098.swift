import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Account.AiGateway {
    public struct Token: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
    }
}

extension Netlify.Path.Account.AiGateway {
    public var token: Netlify.Path.Account.AiGateway.Token { .init(contract: contract, accountId: accountId) }
}

extension Netlify.Path.Account.AiGateway.Token {
    public func get() async throws(Netlify.Failure) -> Netlify.AiGatewayToken { try await self.contract.accounts.aiGateway.token.get(accountId: self.accountId) }
}
