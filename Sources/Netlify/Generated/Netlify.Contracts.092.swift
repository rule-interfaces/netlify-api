public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Account {
    public struct Env: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
    }
}

extension Netlify.Path.Account {
    public var env: Netlify.Path.Account.Env { .init(contract: contract, accountId: accountId) }
}

extension Netlify.Path.Account.Env {
    public func list(
        contextName: NetlifyContracts2.Accounts.Env.Request.ListQuery.ContextName? = nil,
        scope: NetlifyContracts2.Accounts.Env.Request.ListQuery.Scope? = nil,
        siteId: String? = nil
    ) async throws(Netlify.Failure) -> [Netlify.EnvVar] {
        try await self.contract.accounts.env.list(accountId: self.accountId, NetlifyContracts2.Accounts.Env.Request.ListQuery(contextName: contextName, scope: scope, siteId: siteId))
    }

    public func create(_ query: NetlifyContracts2.Accounts.Env.Request.CreateQuery, _ request: [NetlifyContracts2.Accounts.Env.Request.CreateBody]) async throws(Netlify.Failure) -> [Netlify.EnvVar] {
        try await self.contract.accounts.env.create(accountId: self.accountId, query, request)
    }
}
