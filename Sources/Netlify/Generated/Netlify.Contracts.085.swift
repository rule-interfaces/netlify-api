import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.IdentityStep.Users {
    public struct Lookup: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let identityId: String
    }
}

extension Netlify.Path.Site.IdentityStep.Users {
    public var lookup: Netlify.Path.Site.IdentityStep.Users.Lookup { .init(contract: contract, siteId: siteId, identityId: identityId) }
}

extension Netlify.Path.Site.IdentityStep.Users.Lookup {
    public func create(email: String) async throws(Netlify.Failure) -> Netlify.IdentityUser {
        try await self.contract.sites.identity.users.lookup.create(siteId: self.siteId, identityId: self.identityId, NetlifyContracts1.Sites.Identity.Users.Lookup.Request.Create(email: email))
    }
}
