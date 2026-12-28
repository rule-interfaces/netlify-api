public import Netlify_Types

extension Netlify.Path.Site.Database {
    public struct Compute: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site.Database {
    public var compute: Netlify.Path.Site.Database.Compute { .init(contract: contract, siteId: siteId) }
}
