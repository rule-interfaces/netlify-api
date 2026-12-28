import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct AgentRunnerHooks: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var agentRunnerHooks: Netlify.Path.Site.AgentRunnerHooks { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.AgentRunnerHooks {
    public func list() async throws(Netlify.Failure) -> [Netlify.AgentRunnerHook] { try await self.contract.sites.agentRunnerHooks.list(siteId: self.siteId) }

    public func create(title: String? = nil, branch: String? = nil, prompt: String? = nil, agent: String? = nil) async throws(Netlify.Failure) -> Netlify.AgentRunnerHookCreated {
        try await self.contract.sites.agentRunnerHooks.create(siteId: self.siteId, NetlifyContracts1.Sites.AgentRunnerHooks.Request.Create(title: title, branch: branch, prompt: prompt, agent: agent))
    }
}
