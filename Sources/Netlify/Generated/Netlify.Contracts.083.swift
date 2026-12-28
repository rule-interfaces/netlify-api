public import Netlify_Types

extension Netlify.Path.Site {
    public struct IdentityStep: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let identityId: String
    }
}

extension Netlify.Path.Site {
    public func identity(_ identityId: String) -> Netlify.Path.Site.IdentityStep { .init(contract: contract, siteId: siteId, identityId: identityId) }
}
