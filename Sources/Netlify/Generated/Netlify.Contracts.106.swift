public import Byte
public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Deploy {
    public struct Function: Sendable {
        package let contract: NetlifyContracts.API
        package let deployId: String
        package let name: String
    }
}

extension Netlify.Path.Deploy {
    public func function(_ name: String) -> Netlify.Path.Deploy.Function { .init(contract: contract, deployId: deployId, name: name) }
}

extension Netlify.Path.Deploy.Function {
    public func upload(
        _ query: NetlifyContracts2.Deploys.Functions.Request.UploadQuery,
        _ headers: NetlifyContracts2.Deploys.Functions.Request.UploadHeaders,
        _ request: [Byte]
    ) async throws(Netlify.Failure) -> Netlify.Function {
        try await self.contract.deploys.functions.upload(deployId: self.deployId, name: self.name, query, headers, request)
    }
}
