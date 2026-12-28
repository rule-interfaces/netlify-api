public import Byte
public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Deploy {
    public struct File: Sendable {
        package let contract: NetlifyContracts.API
        package let deployId: String
        package let path: String
    }
}

extension Netlify.Path.Deploy {
    public func file(_ path: String) -> Netlify.Path.Deploy.File { .init(contract: contract, deployId: deployId, path: path) }
}

extension Netlify.Path.Deploy.File {
    public func get(raw: Bool? = nil) async throws(Netlify.Failure) -> Netlify.File {
        try await self.contract.deploys.files.get(deployId: self.deployId, path: self.path, NetlifyContracts2.Deploys.Files.Request.GetQuery(raw: raw))
    }

    public func upload(_ query: NetlifyContracts2.Deploys.Files.Request.UploadQuery, _ request: [Byte]) async throws(Netlify.Failure) -> Netlify.File {
        try await self.contract.deploys.files.upload(deployId: self.deployId, path: self.path, query, request)
    }
}
