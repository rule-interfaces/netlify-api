public import Netlify_Types

extension Netlify.Path.Account {
    public struct AiGateway: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
    }
}

extension Netlify.Path.Account {
    public var aiGateway: Netlify.Path.Account.AiGateway { .init(contract: contract, accountId: accountId) }
}
