public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct Build: Sendable {
        package let contract: NetlifyContracts.API
        package let buildId: String
    }
}

extension Netlify.Path {
    public func build(_ buildId: String) -> Netlify.Path.Build { .init(contract: contract, buildId: buildId) }
}

extension Netlify.Path.Build {
    public func get() async throws(Netlify.Failure) -> Netlify.Build { try await self.contract.builds.get(buildId: self.buildId) }

    public func log(message: String? = nil, error: Bool? = nil, section: NetlifyContracts2.Builds.Request.Log.Section? = nil) async throws(Netlify.Failure) {
        try await self.contract.builds.log(buildId: self.buildId, NetlifyContracts2.Builds.Request.Log(message: message, error: error, section: section))
    }

    public func start(buildbotVersion: String? = nil, buildVersion: String? = nil, taskId: String? = nil) async throws(Netlify.Failure) {
        try await self.contract.builds.start(buildId: self.buildId, NetlifyContracts2.Builds.Request.StartQuery(buildbotVersion: buildbotVersion, buildVersion: buildVersion, taskId: taskId))
    }
}
