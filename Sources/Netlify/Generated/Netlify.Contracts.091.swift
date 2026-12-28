import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct Account: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
    }
}

extension Netlify.Path {
    public func account(_ accountId: String) -> Netlify.Path.Account { .init(contract: contract, accountId: accountId) }
}

extension Netlify.Path.Account {
    public func get() async throws(Netlify.Failure) -> Netlify.AccountMembership { try await self.contract.accounts.get(accountId: self.accountId) }

    public func update(
        name: String? = nil,
        slug: String? = nil,
        typeId: String? = nil,
        extraSeatsBlock: Int64? = nil,
        billingName: String? = nil,
        billingEmail: String? = nil,
        billingDetails: String? = nil
    ) async throws(Netlify.Failure) -> Netlify.AccountMembership {
        try await self.contract.accounts.update(
            accountId: self.accountId,
            NetlifyContracts2.Accounts.Request.Update(
                name: name,
                slug: slug,
                typeId: typeId,
                extraSeatsBlock: extraSeatsBlock,
                billingName: billingName,
                billingEmail: billingEmail,
                billingDetails: billingDetails
            )
        )
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.accounts.delete(accountId: self.accountId) }
}
