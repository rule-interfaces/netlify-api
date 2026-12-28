import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct DeployKey: Sendable {
        package let contract: NetlifyContracts.API
        package let keyId: String
    }
}

extension Netlify.Path {
    public func deployKey(_ keyId: String) -> Netlify.Path.DeployKey { .init(contract: contract, keyId: keyId) }
}

extension Netlify.Path.DeployKey {
    public func get() async throws(Netlify.Failure) -> Netlify.DeployKey { try await self.contract.deployKeys.get(keyId: self.keyId) }

    public func delete() async throws(Netlify.Failure) { try await self.contract.deployKeys.delete(keyId: self.keyId) }
}
