public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Account.Env {
    public struct Item: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
        package let key: String
    }
}

extension Netlify.Path.Account.Env {
    public func callAsFunction(_ key: String) -> Netlify.Path.Account.Env.Item { .init(contract: contract, accountId: accountId, key: key) }
}

extension Netlify.Path.Account.Env.Item {
    public func get(siteId: String? = nil) async throws(Netlify.Failure) -> Netlify.EnvVar {
        try await self.contract.accounts.env.get(accountId: self.accountId, key: self.key, NetlifyContracts2.Accounts.Env.Request.GetQuery(siteId: siteId))
    }

    public func replace(_ query: NetlifyContracts2.Accounts.Env.Request.ReplaceQuery, _ request: NetlifyContracts2.Accounts.Env.Request.Replace) async throws(Netlify.Failure) -> Netlify.EnvVar {
        try await self.contract.accounts.env.replace(accountId: self.accountId, key: self.key, query, request)
    }

    public func update(_ query: NetlifyContracts2.Accounts.Env.Request.UpdateQuery, _ request: NetlifyContracts2.Accounts.Env.Request.Update) async throws(Netlify.Failure) -> Netlify.EnvVar {
        try await self.contract.accounts.env.update(accountId: self.accountId, key: self.key, query, request)
    }

    public func delete(siteId: String? = nil) async throws(Netlify.Failure) {
        try await self.contract.accounts.env.delete(accountId: self.accountId, key: self.key, NetlifyContracts2.Accounts.Env.Request.DeleteQuery(siteId: siteId))
    }
}
