public import JSON
import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct SplitTest: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let splitTestId: String
    }
}

extension Netlify.Path.Site {
    public func splitTest(_ splitTestId: String) -> Netlify.Path.Site.SplitTest { .init(contract: contract, siteId: siteId, splitTestId: splitTestId) }
}

extension Netlify.Path.Site.SplitTest {
    public func get() async throws(Netlify.Failure) -> Netlify.SplitTest { try await self.contract.sites.trafficSplits.get(siteId: self.siteId, splitTestId: self.splitTestId) }

    public func update(branchTests: JSON? = nil) async throws(Netlify.Failure) -> Netlify.SplitTest {
        try await self.contract.sites.trafficSplits.update(siteId: self.siteId, splitTestId: self.splitTestId, NetlifyContracts1.Sites.TrafficSplits.Request.Update(branchTests: branchTests))
    }

    public func publish() async throws(Netlify.Failure) { try await self.contract.sites.trafficSplits.publish(siteId: self.siteId, splitTestId: self.splitTestId) }

    public func unpublish() async throws(Netlify.Failure) { try await self.contract.sites.trafficSplits.unpublish(siteId: self.siteId, splitTestId: self.splitTestId) }
}
