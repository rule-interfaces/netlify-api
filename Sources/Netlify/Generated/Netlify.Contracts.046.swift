public import Netlify_Types

extension Netlify.Path.Site {
    public struct PluginRuns: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var pluginRuns: Netlify.Path.Site.PluginRuns { .init(contract: contract, siteId: siteId) }
}
