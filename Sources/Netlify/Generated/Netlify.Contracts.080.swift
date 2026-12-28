public import Netlify_Types

extension Netlify.Path.Site {
    public struct Addon: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let addon: String
    }
}

extension Netlify.Path.Site {
    public func addon(_ addon: String) -> Netlify.Path.Site.Addon { .init(contract: contract, siteId: siteId, addon: addon) }
}
