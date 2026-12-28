import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct DeployKeys: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var deployKeys: Netlify.Path.DeployKeys { .init(contract: contract) }
}

extension Netlify.Path.DeployKeys {
    public func list() async throws(Netlify.Failure) -> [Netlify.DeployKey] { try await self.contract.deployKeys.list() }

    public func create() async throws(Netlify.Failure) -> Netlify.DeployKey { try await self.contract.deployKeys.create() }
}
