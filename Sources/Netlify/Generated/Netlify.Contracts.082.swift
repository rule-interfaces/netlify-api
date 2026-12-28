public import JSON
import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Addon {
    public struct Instance: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let addon: String
        package let instanceId: String
    }
}

extension Netlify.Path.Site.Addon {
    public func instance(_ instanceId: String) -> Netlify.Path.Site.Addon.Instance { .init(contract: contract, siteId: siteId, addon: addon, instanceId: instanceId) }
}

extension Netlify.Path.Site.Addon.Instance {
    public func get() async throws(Netlify.Failure) -> Netlify.ServiceInstance {
        try await self.contract.sites.services.instances.get(siteId: self.siteId, addon: self.addon, instanceId: self.instanceId)
    }

    public func update(_ request: JSON) async throws(Netlify.Failure) {
        try await self.contract.sites.services.instances.update(siteId: self.siteId, addon: self.addon, instanceId: self.instanceId, request)
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.services.instances.delete(siteId: self.siteId, addon: self.addon, instanceId: self.instanceId) }
}
