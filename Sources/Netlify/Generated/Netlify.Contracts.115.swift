import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.AgentRunner {
    public struct Diff: Sendable {
        package let contract: NetlifyContracts.API
        package let agentRunnerId: String
    }
}

extension Netlify.Path.AgentRunner {
    public var diff: Netlify.Path.AgentRunner.Diff { .init(contract: contract, agentRunnerId: agentRunnerId) }
}

extension Netlify.Path.AgentRunner.Diff {
    public func get(page: Int32? = nil, perPage: Int32? = nil, stripBinary: Bool? = nil) async throws(Netlify.Failure) -> String {
        try await self.contract.agentRunners.diff.get(agentRunnerId: self.agentRunnerId, NetlifyContracts2.AgentRunners.Diff.Request.GetQuery(page: page, perPage: perPage, stripBinary: stripBinary))
    }
}
