import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Enable: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var enable: Netlify.Path.Site.Enable { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Enable {
    public func run() async throws(Netlify.Failure) { try await self.contract.sites.enable.run(siteId: self.siteId) }
}
