public import JSON
import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Metadata: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var metadata: Netlify.Path.Site.Metadata { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Metadata {
    public func get() async throws(Netlify.Failure) -> JSON { try await self.contract.sites.metadata.get(siteId: self.siteId) }

    public func update(_ request: JSON) async throws(Netlify.Failure) { try await self.contract.sites.metadata.update(siteId: self.siteId, request) }
}
