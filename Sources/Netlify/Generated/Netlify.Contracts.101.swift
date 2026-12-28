import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Deploy {
    public struct Files: Sendable {
        package let contract: NetlifyContracts.API
        package let deployId: String
    }
}

extension Netlify.Path.Deploy {
    public var files: Netlify.Path.Deploy.Files { .init(contract: contract, deployId: deployId) }
}

extension Netlify.Path.Deploy.Files {
    public func list() async throws(Netlify.Failure) -> [Netlify.File] { try await self.contract.deploys.files.list(deployId: self.deployId) }
}
