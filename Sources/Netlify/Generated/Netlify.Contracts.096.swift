import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Account {
    public struct Audit: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
    }
}

extension Netlify.Path.Account {
    public var audit: Netlify.Path.Account.Audit { .init(contract: contract, accountId: accountId) }
}

extension Netlify.Path.Account.Audit {
    public func list(query: String? = nil, logType: String? = nil, page: Int32? = nil, perPage: Int32? = nil) async throws(Netlify.Failure) -> [Netlify.AuditLog] {
        try await self.contract.accounts.audit.list(accountId: self.accountId, NetlifyContracts2.Accounts.Audit.Request.ListQuery(query: query, logType: logType, page: page, perPage: perPage))
    }
}
