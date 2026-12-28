import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Account.Env.Item.Value {
    public struct Item: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
        package let key: String
        package let id: String
    }
}

extension Netlify.Path.Account.Env.Item.Value {
    public func callAsFunction(_ id: String) -> Netlify.Path.Account.Env.Item.Value.Item { .init(contract: contract, accountId: accountId, key: key, id: id) }
}

extension Netlify.Path.Account.Env.Item.Value.Item {
    public func delete(siteId: String? = nil) async throws(Netlify.Failure) {
        try await self.contract.accounts.env.value.delete(accountId: self.accountId, key: self.key, id: self.id, NetlifyContracts2.Accounts.Env.Value.Request.DeleteQuery(siteId: siteId))
    }
}
