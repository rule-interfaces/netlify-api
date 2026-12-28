import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct AgentRunner: Sendable {
        package let contract: NetlifyContracts.API
        package let agentRunnerId: String
    }
}

extension Netlify.Path {
    public func agentRunner(_ agentRunnerId: String) -> Netlify.Path.AgentRunner { .init(contract: contract, agentRunnerId: agentRunnerId) }
}

extension Netlify.Path.AgentRunner {
    public func get() async throws(Netlify.Failure) -> Netlify.AgentRunner { try await self.contract.agentRunners.get(agentRunnerId: self.agentRunnerId) }

    public func update() async throws(Netlify.Failure) -> Netlify.AgentRunner { try await self.contract.agentRunners.update(agentRunnerId: self.agentRunnerId) }

    public func delete() async throws(Netlify.Failure) { try await self.contract.agentRunners.delete(agentRunnerId: self.agentRunnerId) }

    public func stop() async throws(Netlify.Failure) { try await self.contract.agentRunners.stop(agentRunnerId: self.agentRunnerId) }

    public func archive() async throws(Netlify.Failure) { try await self.contract.agentRunners.archive(agentRunnerId: self.agentRunnerId) }

    public func pullRequest() async throws(Netlify.Failure) -> Netlify.AgentRunner { try await self.contract.agentRunners.pullRequest(agentRunnerId: self.agentRunnerId) }

    public func commit(targetBranch: String) async throws(Netlify.Failure) -> Netlify.AgentRunner {
        try await self.contract.agentRunners.commit(agentRunnerId: self.agentRunnerId, NetlifyContracts2.AgentRunners.Request.CommitQuery(targetBranch: targetBranch))
    }
}
