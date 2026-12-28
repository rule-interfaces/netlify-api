public import JSON
import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct TrafficSplits: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var trafficSplits: Netlify.Path.Site.TrafficSplits { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.TrafficSplits {
    public func list() async throws(Netlify.Failure) -> [Netlify.SplitTest] { try await self.contract.sites.trafficSplits.list(siteId: self.siteId) }

    public func create(branchTests: JSON? = nil) async throws(Netlify.Failure) -> Netlify.SplitTest {
        try await self.contract.sites.trafficSplits.create(siteId: self.siteId, NetlifyContracts1.Sites.TrafficSplits.Request.Create(branchTests: branchTests))
    }
}
