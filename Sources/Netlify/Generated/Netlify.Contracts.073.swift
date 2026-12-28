import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct File: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let filePath: String
    }
}

extension Netlify.Path.Site {
    public func file(_ filePath: String) -> Netlify.Path.Site.File { .init(contract: contract, siteId: siteId, filePath: filePath) }
}

extension Netlify.Path.Site.File {
    public func get(raw: Bool? = nil) async throws(Netlify.Failure) -> Netlify.File {
        try await self.contract.sites.files.get(siteId: self.siteId, filePath: self.filePath, NetlifyContracts1.Sites.Files.Request.GetQuery(raw: raw))
    }
}
