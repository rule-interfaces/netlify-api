public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.AgentRunners {
    public struct UploadUrl: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path.AgentRunners {
    public var uploadUrl: Netlify.Path.AgentRunners.UploadUrl { .init(contract: contract) }
}

extension Netlify.Path.AgentRunners.UploadUrl {
    public func create(accountId: String, filename: String, contentType: String) async throws(Netlify.Failure) -> NetlifyContracts2.AgentRunners.UploadUrl.Reply.Create {
        try await self.contract.agentRunners.uploadUrl.create(NetlifyContracts2.AgentRunners.UploadUrl.Request.CreateQuery(accountId: accountId, filename: filename, contentType: contentType))
    }
}
