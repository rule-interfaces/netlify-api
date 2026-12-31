public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Builds: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var builds: Netlify.Path.Site.Builds { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Builds {
    public func list(sha: String? = nil, page: Int32? = nil, perPage: Int32? = nil) async throws(Netlify.Failure) -> [Netlify.Build] {
        try await self.contract.sites.builds.list(siteId: self.siteId, NetlifyContracts1.Sites.Builds.Request.ListQuery(sha: sha, page: page, perPage: perPage))
    }

    public func create(
        branch: String? = nil,
        clearCache: Bool? = nil,
        commitSha: String? = nil,
        draft: Bool? = nil,
        image: String? = nil,
        reviewId: Int64? = nil,
        templateId: String? = nil,
        title: String? = nil,
        zip: HTTP.Body.Multipart.File? = nil
    ) async throws(Netlify.Failure) -> Netlify.Build {
        try await self.contract.sites.builds.create(
            siteId: self.siteId,
            NetlifyContracts1.Sites.Builds.Request.CreateQuery(
                branch: branch,
                clearCache: clearCache,
                commitSha: commitSha,
                draft: draft,
                image: image,
                reviewId: reviewId,
                templateId: templateId,
                title: title
            ),
            NetlifyContracts1.Sites.Builds.Request.Create(zip: zip)
        )
    }
}
