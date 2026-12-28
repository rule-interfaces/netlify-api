public import Netlify_Types

extension Netlify.Path.Site {
    public struct Plugins: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var plugins: Netlify.Path.Site.Plugins { .init(contract: contract, siteId: siteId) }
}
