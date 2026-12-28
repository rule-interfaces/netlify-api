import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct AgentRunnerHook: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let id: String
    }
}

extension Netlify.Path.Site {
    public func agentRunnerHook(_ id: String) -> Netlify.Path.Site.AgentRunnerHook { .init(contract: contract, siteId: siteId, id: id) }
}

extension Netlify.Path.Site.AgentRunnerHook {
    public func get() async throws(Netlify.Failure) -> Netlify.AgentRunnerHook { try await self.contract.sites.agentRunnerHooks.get(siteId: self.siteId, id: self.id) }

    public func update(title: String? = nil, branch: String? = nil, prompt: String? = nil, agent: String? = nil) async throws(Netlify.Failure) {
        try await self.contract.sites.agentRunnerHooks.update(
            siteId: self.siteId,
            id: self.id,
            NetlifyContracts1.Sites.AgentRunnerHooks.Request.Update(title: title, branch: branch, prompt: prompt, agent: agent)
        )
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.agentRunnerHooks.delete(siteId: self.siteId, id: self.id) }
}
