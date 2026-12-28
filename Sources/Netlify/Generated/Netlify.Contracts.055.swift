public import Netlify_Types

extension Netlify.Path.Site {
    public struct AiGateway: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var aiGateway: Netlify.Path.Site.AiGateway { .init(contract: contract, siteId: siteId) }
}
