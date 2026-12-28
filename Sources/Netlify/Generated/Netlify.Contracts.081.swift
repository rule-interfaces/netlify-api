public import JSON
import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Addon {
    public struct Instances: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let addon: String
    }
}

extension Netlify.Path.Site.Addon {
    public var instances: Netlify.Path.Site.Addon.Instances { .init(contract: contract, siteId: siteId, addon: addon) }
}

extension Netlify.Path.Site.Addon.Instances {
    public func create(_ request: JSON) async throws(Netlify.Failure) -> Netlify.ServiceInstance {
        try await self.contract.sites.services.instances.create(siteId: self.siteId, addon: self.addon, request)
    }
}
