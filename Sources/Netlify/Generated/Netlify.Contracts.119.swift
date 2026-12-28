import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct Service: Sendable {
        package let contract: NetlifyContracts.API
        package let addonName: String
    }
}

extension Netlify.Path {
    public func service(_ addonName: String) -> Netlify.Path.Service { .init(contract: contract, addonName: addonName) }
}

extension Netlify.Path.Service {
    public func get() async throws(Netlify.Failure) -> Netlify.Service { try await self.contract.services.get(addonName: self.addonName) }
}
