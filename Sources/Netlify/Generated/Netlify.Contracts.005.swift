import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Accounts {
    public struct Types: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path.Accounts {
    public var types: Netlify.Path.Accounts.Types { .init(contract: contract) }
}

extension Netlify.Path.Accounts.Types {
    public func list() async throws(Netlify.Failure) -> [Netlify.AccountType] { try await self.contract.accounts.types.list() }
}
