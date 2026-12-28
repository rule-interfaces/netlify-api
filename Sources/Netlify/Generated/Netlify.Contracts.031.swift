import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Submissions: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var submissions: Netlify.Path.Site.Submissions { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Submissions {
    public func list(page: Int32? = nil, perPage: Int32? = nil) async throws(Netlify.Failure) -> [Netlify.Submission] {
        try await self.contract.sites.submissions.list(siteId: self.siteId, NetlifyContracts1.Sites.Submissions.Request.ListQuery(page: page, perPage: perPage))
    }
}
