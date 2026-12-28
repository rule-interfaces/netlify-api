import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Files: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var files: Netlify.Path.Site.Files { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Files {
    public func list() async throws(Netlify.Failure) -> [Netlify.File] { try await self.contract.sites.files.list(siteId: self.siteId) }
}
