public import Form
import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct AgentRunners: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var agentRunners: Netlify.Path.AgentRunners { .init(contract: contract) }
}

extension Netlify.Path.AgentRunners {
    public func list(
        siteId: String,
        accountId: String,
        page: Int32? = nil,
        perPage: Int32? = nil,
        state: String? = nil,
        title: String? = nil,
        branch: String? = nil,
        resultBranch: String? = nil,
        userId: String? = nil,
        from: Int64? = nil,
        to: Int64? = nil
    ) async throws(Netlify.Failure) -> [Netlify.AgentRunner] {
        try await self.contract.agentRunners.list(
            NetlifyContracts2.AgentRunners.Request.ListQuery(
                siteId: siteId,
                accountId: accountId,
                page: page,
                perPage: perPage,
                state: state,
                title: title,
                branch: branch,
                resultBranch: resultBranch,
                userId: userId,
                from: from,
                to: to
            )
        )
    }

    public func create(
        siteId: String,
        deployId: String? = nil,
        branch: String? = nil,
        prompt: String? = nil,
        agent: String? = nil,
        model: String? = nil,
        parentAgentRunnerId: String? = nil,
        devServerImage: String? = nil,
        fileKeys: Netlify.Joined<String>? = nil
    ) async throws(Netlify.Failure) -> Netlify.AgentRunner {
        try await self.contract.agentRunners.create(
            NetlifyContracts2.AgentRunners.Request.CreateQuery(
                siteId: siteId,
                deployId: deployId,
                branch: branch,
                prompt: prompt,
                agent: agent,
                model: model,
                parentAgentRunnerId: parentAgentRunnerId,
                devServerImage: devServerImage,
                fileKeys: fileKeys
            )
        )
    }
}
