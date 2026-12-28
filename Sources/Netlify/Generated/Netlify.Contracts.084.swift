public import Netlify_Types

extension Netlify.Path.Site.IdentityStep {
    public struct Users: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let identityId: String
    }
}

extension Netlify.Path.Site.IdentityStep {
    public var users: Netlify.Path.Site.IdentityStep.Users { .init(contract: contract, siteId: siteId, identityId: identityId) }
}
