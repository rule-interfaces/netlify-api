public import Netlify_Contracts_2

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

    public func replace(
        siteId: String? = nil,
        key: String? = nil,
        scopes: [NetlifyContracts2.Accounts.Env.Request.Replace.Scopes]? = nil,
        values: [Netlify.EnvVarValue]? = nil,
        isSecret: Bool? = nil
    ) async throws(Netlify.Failure) -> Netlify.EnvVar {
        try await self.contract.accounts.env.replace(
            accountId: self.accountId,
            key: self.key,
            NetlifyContracts2.Accounts.Env.Request.ReplaceQuery(siteId: siteId),
            NetlifyContracts2.Accounts.Env.Request.Replace(key: key, scopes: scopes, values: values, isSecret: isSecret)
        )
    }

    public func update(
        siteId: String? = nil,
        context: NetlifyContracts2.Accounts.Env.Request.Update.Context? = nil,
        contextParameter: String? = nil,
        value: String? = nil
    ) async throws(Netlify.Failure) -> Netlify.EnvVar {
        try await self.contract.accounts.env.update(
            accountId: self.accountId,
            key: self.key,
            NetlifyContracts2.Accounts.Env.Request.UpdateQuery(siteId: siteId),
            NetlifyContracts2.Accounts.Env.Request.Update(context: context, contextParameter: contextParameter, value: value)
        )
    }

    public func delete(siteId: String? = nil) async throws(Netlify.Failure) {
        try await self.contract.accounts.env.delete(accountId: self.accountId, key: self.key, NetlifyContracts2.Accounts.Env.Request.DeleteQuery(siteId: siteId))
    }
}
