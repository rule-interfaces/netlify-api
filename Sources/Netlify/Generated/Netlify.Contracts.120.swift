public import JSON
import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Service {
    public struct Manifest: Sendable {
        package let contract: NetlifyContracts.API
        package let addonName: String
    }
}

extension Netlify.Path.Service {
    public var manifest: Netlify.Path.Service.Manifest { .init(contract: contract, addonName: addonName) }
}

extension Netlify.Path.Service.Manifest {
    public func get() async throws(Netlify.Failure) -> JSON { try await self.contract.services.manifest.get(addonName: self.addonName) }
}
