import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Snippet: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let snippetId: String
    }
}

extension Netlify.Path.Site {
    public func snippet(_ snippetId: String) -> Netlify.Path.Site.Snippet { .init(contract: contract, siteId: siteId, snippetId: snippetId) }
}

extension Netlify.Path.Site.Snippet {
    public func get() async throws(Netlify.Failure) -> Netlify.Snippet { try await self.contract.sites.snippets.get(siteId: self.siteId, snippetId: self.snippetId) }

    public func update(
        id: Int32? = nil,
        siteId: String? = nil,
        title: String? = nil,
        general: String? = nil,
        generalPosition: String? = nil,
        goal: String? = nil,
        goalPosition: String? = nil
    ) async throws(Netlify.Failure) {
        try await self.contract.sites.snippets.update(
            siteId: self.siteId,
            snippetId: self.snippetId,
            NetlifyContracts1.Sites.Snippets.Request.Update(id: id, siteId: siteId, title: title, general: general, generalPosition: generalPosition, goal: goal, goalPosition: goalPosition)
        )
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.snippets.delete(siteId: self.siteId, snippetId: self.snippetId) }
}
