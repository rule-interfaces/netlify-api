public import Form
import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.PluginRuns {
    public struct Latest: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site.PluginRuns {
    public var latest: Netlify.Path.Site.PluginRuns.Latest { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.PluginRuns.Latest {
    public func list(packages: Netlify.Joined<String>, state: String? = nil) async throws(Netlify.Failure) -> [Netlify.PluginRun] {
        try await self.contract.sites.pluginRuns.latest.list(siteId: self.siteId, NetlifyContracts1.Sites.PluginRuns.Latest.Request.ListQuery(packages: packages, state: state))
    }
}
