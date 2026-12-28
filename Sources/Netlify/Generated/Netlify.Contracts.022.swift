import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct User: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var user: Netlify.Path.User { .init(contract: contract) }
}

extension Netlify.Path.User {
    public func get() async throws(Netlify.Failure) -> Netlify.User { try await self.contract.user.get() }
}
