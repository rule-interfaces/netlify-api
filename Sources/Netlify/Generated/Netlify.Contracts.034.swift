import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Snippets: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var snippets: Netlify.Path.Site.Snippets { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Snippets {
    public func list() async throws(Netlify.Failure) -> [Netlify.Snippet] { try await self.contract.sites.snippets.list(siteId: self.siteId) }

    public func create(
        id: Int32? = nil,
        siteId: String? = nil,
        title: String? = nil,
        general: String? = nil,
        generalPosition: String? = nil,
        goal: String? = nil,
        goalPosition: String? = nil
    ) async throws(Netlify.Failure) -> Netlify.Snippet {
        try await self.contract.sites.snippets.create(
            siteId: self.siteId,
            NetlifyContracts1.Sites.Snippets.Request.Create(id: id, siteId: siteId, title: title, general: general, generalPosition: generalPosition, goal: goal, goalPosition: goalPosition)
        )
    }
}
