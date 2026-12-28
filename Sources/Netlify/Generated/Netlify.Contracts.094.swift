public import Netlify_Types

extension Netlify.Path.Account.Env.Item {
    public struct Value: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
        package let key: String
    }
}

extension Netlify.Path.Account.Env.Item {
    public var value: Netlify.Path.Account.Env.Item.Value { .init(contract: contract, accountId: accountId, key: key) }
}
