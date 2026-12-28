public import Byte
public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Deploy {
    public struct ServerStep: Sendable {
        package let contract: NetlifyContracts.API
        package let deployId: String
        package let codeSha: String
    }
}

extension Netlify.Path.Deploy {
    public func server(_ codeSha: String) -> Netlify.Path.Deploy.ServerStep { .init(contract: contract, deployId: deployId, codeSha: codeSha) }
}

extension Netlify.Path.Deploy.ServerStep {
    public func upload(
        _ query: NetlifyContracts2.Deploys.Server.Request.UploadQuery,
        _ headers: NetlifyContracts2.Deploys.Server.Request.UploadHeaders,
        _ request: [Byte]
    ) async throws(Netlify.Failure) {
        try await self.contract.deploys.server.upload(deployId: self.deployId, codeSha: self.codeSha, query, headers, request)
    }
}
