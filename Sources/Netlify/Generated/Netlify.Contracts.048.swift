import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct ServiceInstances: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var serviceInstances: Netlify.Path.Site.ServiceInstances { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.ServiceInstances {
    public func list() async throws(Netlify.Failure) -> [Netlify.ServiceInstance] { try await self.contract.sites.serviceInstances.list(siteId: self.siteId) }
}
