public import Byte
public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Deploy {
    public struct EdgeFunction: Sendable {
        package let contract: NetlifyContracts.API
        package let deployId: String
        package let codeSha: String
    }
}

extension Netlify.Path.Deploy {
    public func edgeFunction(_ codeSha: String) -> Netlify.Path.Deploy.EdgeFunction { .init(contract: contract, deployId: deployId, codeSha: codeSha) }
}

extension Netlify.Path.Deploy.EdgeFunction {
    public func upload(_ headers: NetlifyContracts2.Deploys.EdgeFunctions.Request.UploadHeaders, _ request: [Byte]) async throws(Netlify.Failure) {
        try await self.contract.deploys.edgeFunctions.upload(deployId: self.deployId, codeSha: self.codeSha, headers, request)
    }
}
