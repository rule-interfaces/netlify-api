import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct Deploy: Sendable {
        package let contract: NetlifyContracts.API
        package let deployId: String
    }
}

extension Netlify.Path {
    public func deploy(_ deployId: String) -> Netlify.Path.Deploy { .init(contract: contract, deployId: deployId) }
}

extension Netlify.Path.Deploy {
    public func cancel() async throws(Netlify.Failure) -> Netlify.Deploy { try await self.contract.deploys.cancel(deployId: self.deployId) }

    public func get() async throws(Netlify.Failure) -> Netlify.Deploy { try await self.contract.deploys.get(deployId: self.deployId) }

    public func delete() async throws(Netlify.Failure) { try await self.contract.deploys.delete(deployId: self.deployId) }

    public func lock() async throws(Netlify.Failure) -> Netlify.Deploy { try await self.contract.deploys.lock(deployId: self.deployId) }

    public func unlock() async throws(Netlify.Failure) -> Netlify.Deploy { try await self.contract.deploys.unlock(deployId: self.deployId) }

    public func createPluginRun(
        package: String? = nil,
        version: String? = nil,
        state: String? = nil,
        reportingEvent: String? = nil,
        title: String? = nil,
        summary: String? = nil,
        text: String? = nil
    ) async throws(Netlify.Failure) -> Netlify.PluginRun {
        try await self.contract.deploys.createPluginRun(
            deployId: self.deployId,
            NetlifyContracts2.Deploys.Request.CreatePluginRun(package: package, version: version, state: state, reportingEvent: reportingEvent, title: title, summary: summary, text: text)
        )
    }
}
