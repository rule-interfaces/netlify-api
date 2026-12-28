public import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Env: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var env: Netlify.Path.Site.Env { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Env {
    public func list(
        contextName: NetlifyContracts1.Sites.Env.Request.ListQuery.ContextName? = nil,
        scope: NetlifyContracts1.Sites.Env.Request.ListQuery.Scope? = nil
    ) async throws(Netlify.Failure) -> [Netlify.EnvVar] {
        try await self.contract.sites.env.list(siteId: self.siteId, NetlifyContracts1.Sites.Env.Request.ListQuery(contextName: contextName, scope: scope))
    }
}
