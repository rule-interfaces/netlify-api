public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Team {
    public struct Member: Sendable {
        package let contract: NetlifyContracts.API
        package let accountSlug: String
        package let memberId: String
    }
}

extension Netlify.Path.Team {
    public func member(_ memberId: String) -> Netlify.Path.Team.Member { .init(contract: contract, accountSlug: accountSlug, memberId: memberId) }
}

extension Netlify.Path.Team.Member {
    public func get() async throws(Netlify.Failure) -> Netlify.Member { try await self.contract.members.get(accountSlug: self.accountSlug, memberId: self.memberId) }

    public func update(
        role: NetlifyContracts2.Members.Request.Update.Role? = nil,
        siteAccess: NetlifyContracts2.Members.Request.Update.SiteAccess? = nil,
        siteIds: [String]? = nil
    ) async throws(Netlify.Failure) -> Netlify.Member {
        try await self.contract.members.update(accountSlug: self.accountSlug, memberId: self.memberId, NetlifyContracts2.Members.Request.Update(role: role, siteAccess: siteAccess, siteIds: siteIds))
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.members.delete(accountSlug: self.accountSlug, memberId: self.memberId) }
}
