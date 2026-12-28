public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.AgentRunner {
    public struct Sessions: Sendable {
        package let contract: NetlifyContracts.API
        package let agentRunnerId: String
    }
}

extension Netlify.Path.AgentRunner {
    public var sessions: Netlify.Path.AgentRunner.Sessions { .init(contract: contract, agentRunnerId: agentRunnerId) }
}

extension Netlify.Path.AgentRunner.Sessions {
    public func list(
        page: Int32? = nil,
        perPage: Int32? = nil,
        state: String? = nil,
        from: Int64? = nil,
        to: Int64? = nil,
        orderBy: NetlifyContracts2.AgentRunners.Sessions.Request.ListQuery.OrderBy? = nil
    ) async throws(Netlify.Failure) -> [Netlify.AgentRunnerSession] {
        try await self.contract.agentRunners.sessions.list(
            agentRunnerId: self.agentRunnerId,
            NetlifyContracts2.AgentRunners.Sessions.Request.ListQuery(page: page, perPage: perPage, state: state, from: from, to: to, orderBy: orderBy)
        )
    }

    public func create(
        _ query: NetlifyContracts2.AgentRunners.Sessions.Request.CreateQuery,
        _ request: NetlifyContracts2.AgentRunners.Sessions.Request.Create
    ) async throws(Netlify.Failure) -> Netlify.AgentRunnerSession {
        try await self.contract.agentRunners.sessions.create(agentRunnerId: self.agentRunnerId, query, request)
    }
}
