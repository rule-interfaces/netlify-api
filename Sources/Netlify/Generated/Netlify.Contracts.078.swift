public import Netlify_Contracts_1

extension Netlify.Path.Site {
    public struct Deploy: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let deployId: String
    }
}

extension Netlify.Path.Site {
    public func deploy(_ deployId: String) -> Netlify.Path.Site.Deploy { .init(contract: contract, siteId: siteId, deployId: deployId) }
}

extension Netlify.Path.Site.Deploy {
    public func get() async throws(Netlify.Failure) -> Netlify.Deploy { try await self.contract.sites.deploys.get(siteId: self.siteId, deployId: self.deployId) }

    public func update(
        commitRef: String? = nil,
        files: [String: String]? = nil,
        zip: String? = nil,
        draft: Bool? = nil,
        async: Bool? = nil,
        functions: [String: String]? = nil,
        edgeFunctions: [String: String]? = nil,
        server: NetlifyContracts1.Sites.Deploys.Request.Update.Server? = nil,
        functionSchedules: [Netlify.FunctionSchedule]? = nil,
        functionsConfig: [String: Netlify.FunctionConfig]? = nil,
        branch: String? = nil,
        framework: String? = nil,
        frameworkVersion: String? = nil,
        environment: [Netlify.DeployEnvironmentVariable]? = nil
    ) async throws(Netlify.Failure) -> Netlify.Deploy {
        try await self.contract.sites.deploys.update(
            siteId: self.siteId,
            deployId: self.deployId,
            NetlifyContracts1.Sites.Deploys.Request.UpdateQuery(commitRef: commitRef),
            NetlifyContracts1.Sites.Deploys.Request.Update(
                files: files,
                zip: zip,
                draft: draft,
                async: async,
                functions: functions,
                edgeFunctions: edgeFunctions,
                server: server,
                functionSchedules: functionSchedules,
                functionsConfig: functionsConfig,
                branch: branch,
                framework: framework,
                frameworkVersion: frameworkVersion,
                environment: environment
            )
        )
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.deploys.delete(siteId: self.siteId, deployId: self.deployId) }

    public func restore() async throws(Netlify.Failure) -> Netlify.Deploy { try await self.contract.sites.deploys.restore(siteId: self.siteId, deployId: self.deployId) }
}
