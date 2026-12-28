public import Byte
public import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Deploys: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var deploys: Netlify.Path.Site.Deploys { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Deploys {
    public func list(
        deployPreviews: Bool? = nil,
        production: Bool? = nil,
        state: NetlifyContracts1.Sites.Deploys.Request.ListQuery.State? = nil,
        branch: String? = nil,
        latestPublished: Bool? = nil,
        page: Int32? = nil,
        perPage: Int32? = nil
    ) async throws(Netlify.Failure) -> [Netlify.Deploy] {
        try await self.contract.sites.deploys.list(
            siteId: self.siteId,
            NetlifyContracts1.Sites.Deploys.Request.ListQuery(
                deployPreviews: deployPreviews,
                production: production,
                state: state,
                branch: branch,
                latestPublished: latestPublished,
                page: page,
                perPage: perPage
            )
        )
    }

    public func create(_ query: NetlifyContracts1.Sites.Deploys.Request.CreateQuery, _ request: NetlifyContracts1.Sites.Deploys.Request.Create) async throws(Netlify.Failure) -> Netlify.Deploy {
        try await self.contract.sites.deploys.create(siteId: self.siteId, query, request)
    }

    public func createZip(_ query: NetlifyContracts1.Sites.Deploys.Request.CreateZipQuery, _ request: [Byte]) async throws(Netlify.Failure) -> Netlify.Deploy {
        try await self.contract.sites.deploys.createZip(siteId: self.siteId, query, request)
    }
}
