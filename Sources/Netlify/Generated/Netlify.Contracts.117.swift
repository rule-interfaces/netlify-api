public import JSON
import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.AgentRunner {
    public struct Session: Sendable {
        package let contract: NetlifyContracts.API
        package let agentRunnerId: String
        package let agentRunnerSessionId: String
    }
}

extension Netlify.Path.AgentRunner {
    public func session(_ agentRunnerSessionId: String) -> Netlify.Path.AgentRunner.Session { .init(contract: contract, agentRunnerId: agentRunnerId, agentRunnerSessionId: agentRunnerSessionId) }
}

extension Netlify.Path.AgentRunner.Session {
    public func get() async throws(Netlify.Failure) -> Netlify.AgentRunnerSession {
        try await self.contract.agentRunners.sessions.get(agentRunnerId: self.agentRunnerId, agentRunnerSessionId: self.agentRunnerSessionId)
    }

    public func update(isPublished: Bool? = nil) async throws(Netlify.Failure) -> Netlify.AgentRunnerSession {
        try await self.contract.agentRunners.sessions.update(
            agentRunnerId: self.agentRunnerId,
            agentRunnerSessionId: self.agentRunnerSessionId,
            NetlifyContracts2.AgentRunners.Sessions.Request.UpdateQuery(isPublished: isPublished)
        )
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.agentRunners.sessions.delete(agentRunnerId: self.agentRunnerId, agentRunnerSessionId: self.agentRunnerSessionId) }

    public func stop() async throws(Netlify.Failure) { try await self.contract.agentRunners.sessions.stop(agentRunnerId: self.agentRunnerId, agentRunnerSessionId: self.agentRunnerSessionId) }

    public func answer(refId: String, response: [JSON]? = nil, skipped: Bool? = nil, instruction: String? = nil) async throws(Netlify.Failure) -> Netlify.AgentRunnerSession {
        try await self.contract.agentRunners.sessions.answer(
            agentRunnerId: self.agentRunnerId,
            agentRunnerSessionId: self.agentRunnerSessionId,
            NetlifyContracts2.AgentRunners.Sessions.Request.Answer(refId: refId, response: response, skipped: skipped, instruction: instruction)
        )
    }
}
