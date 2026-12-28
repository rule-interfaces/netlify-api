public import HTTP
public import HTTP_Router_Reply
public import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Database: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var database: Netlify.Path.Site.Database { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Database {
    public func get(role: NetlifyContracts1.Sites.Database.Request.GetQuery.Role? = nil) async throws(Netlify.Failure) -> Netlify.DatabaseResponse {
        try await self.contract.sites.database.get(siteId: self.siteId, NetlifyContracts1.Sites.Database.Request.GetQuery(role: role))
    }

    public func create(region: String? = nil) async throws(Netlify.Failure) -> Netlify.DatabaseResponse {
        try await self.contract.sites.database.create(siteId: self.siteId, NetlifyContracts1.Sites.Database.Request.Create(region: region)).body
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.database.delete(siteId: self.siteId) }

    public func createReply(region: String? = nil) async throws(Netlify.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Netlify.DatabaseResponse> {
        try await self.contract.sites.database.create(siteId: self.siteId, NetlifyContracts1.Sites.Database.Request.Create(region: region))
    }
}
