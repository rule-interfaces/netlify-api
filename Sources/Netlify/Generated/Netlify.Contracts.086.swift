import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.IdentityStep {
    public struct User: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let identityId: String
        package let userId: String
    }
}

extension Netlify.Path.Site.IdentityStep {
    public func user(_ userId: String) -> Netlify.Path.Site.IdentityStep.User { .init(contract: contract, siteId: siteId, identityId: identityId, userId: userId) }
}

extension Netlify.Path.Site.IdentityStep.User {
    public func get() async throws(Netlify.Failure) -> Netlify.IdentityUser { try await self.contract.sites.identity.users.get(siteId: self.siteId, identityId: self.identityId, userId: self.userId) }
}
