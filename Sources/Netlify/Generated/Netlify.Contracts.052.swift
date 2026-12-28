import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct DevServers: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var devServers: Netlify.Path.Site.DevServers { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.DevServers {
    public func list(page: Int32? = nil, perPage: Int32? = nil) async throws(Netlify.Failure) -> [Netlify.DevServer] {
        try await self.contract.sites.devServers.list(siteId: self.siteId, NetlifyContracts1.Sites.DevServers.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(branch: String? = nil) async throws(Netlify.Failure) -> [Netlify.DevServer] {
        try await self.contract.sites.devServers.create(siteId: self.siteId, NetlifyContracts1.Sites.DevServers.Request.CreateQuery(branch: branch))
    }

    public func delete(branch: String? = nil) async throws(Netlify.Failure) {
        try await self.contract.sites.devServers.delete(siteId: self.siteId, NetlifyContracts1.Sites.DevServers.Request.DeleteQuery(branch: branch))
    }
}
