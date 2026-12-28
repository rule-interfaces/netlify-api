public import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct DevServer: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let devServerId: String
    }
}

extension Netlify.Path.Site {
    public func devServer(_ devServerId: String) -> Netlify.Path.Site.DevServer { .init(contract: contract, siteId: siteId, devServerId: devServerId) }
}

extension Netlify.Path.Site.DevServer {
    public func get() async throws(Netlify.Failure) -> Netlify.DevServer { try await self.contract.sites.devServers.get(siteId: self.siteId, devServerId: self.devServerId) }

    public func activity() async throws(Netlify.Failure) -> Netlify.DevServer { try await self.contract.sites.devServers.activity(siteId: self.siteId, devServerId: self.devServerId) }

    public func state(state: NetlifyContracts1.Sites.DevServers.Request.State.StateValue, taskId: String? = nil, error: String? = nil) async throws(Netlify.Failure) -> Netlify.DevServer {
        try await self.contract.sites.devServers.state(siteId: self.siteId, devServerId: self.devServerId, NetlifyContracts1.Sites.DevServers.Request.State(state: state, taskId: taskId, error: error))
    }
}
