public import Netlify_Types

extension Netlify.Path.Site {
    public struct Identity: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var identity: Netlify.Path.Site.Identity { .init(contract: contract, siteId: siteId) }
}
