public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct Accounts: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var accounts: Netlify.Path.Accounts { .init(contract: contract) }
}

extension Netlify.Path.Accounts {
    public func list(minimal: Bool? = nil) async throws(Netlify.Failure) -> [Netlify.AccountMembership] {
        try await self.contract.accounts.list(NetlifyContracts2.Accounts.Request.ListQuery(minimal: minimal))
    }

    public func create(
        name: String,
        typeId: String,
        paymentMethodId: String? = nil,
        period: NetlifyContracts2.Accounts.Request.Create.Period? = nil,
        extraSeatsBlock: Int64? = nil
    ) async throws(Netlify.Failure) -> Netlify.AccountMembership {
        try await self.contract.accounts.create(
            NetlifyContracts2.Accounts.Request.Create(name: name, typeId: typeId, paymentMethodId: paymentMethodId, period: period, extraSeatsBlock: extraSeatsBlock)
        )
    }
}
