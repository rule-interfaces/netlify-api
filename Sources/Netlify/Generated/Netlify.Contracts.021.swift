import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct Services: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var services: Netlify.Path.Services { .init(contract: contract) }
}

extension Netlify.Path.Services {
    public func list(search: String? = nil) async throws(Netlify.Failure) -> [Netlify.Service] { try await self.contract.services.list(NetlifyContracts2.Services.Request.ListQuery(search: search)) }
}
