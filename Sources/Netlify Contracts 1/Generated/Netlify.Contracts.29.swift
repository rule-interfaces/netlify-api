public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrafficSplits: TrafficSplits.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String) async throws(Netlify.Failure) -> [Netlify.SplitTest]
            func create(siteId: String, _ request: NetlifyContracts1.Sites.TrafficSplits.Request.Create) async throws(Netlify.Failure) -> Netlify.SplitTest
            func get(siteId: String, splitTestId: String) async throws(Netlify.Failure) -> Netlify.SplitTest
            func update(siteId: String, splitTestId: String, _ request: NetlifyContracts1.Sites.TrafficSplits.Request.Update) async throws(Netlify.Failure) -> Netlify.SplitTest
            func publish(siteId: String, splitTestId: String) async throws(Netlify.Failure)
            func unpublish(siteId: String, splitTestId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.TrafficSplits: HTTP.Interface {}

extension NetlifyContracts1.Sites.TrafficSplits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "traffic_splits"
    }
}

extension NetlifyContracts1.Sites.TrafficSplits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "traffic_splits"
        HTTP.Body.json(NetlifyContracts1.Sites.TrafficSplits.Request.Create.self)
    }
}

extension NetlifyContracts1.Sites.TrafficSplits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "traffic_splits"
        \.splitTestId
    }
}

extension NetlifyContracts1.Sites.TrafficSplits.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "traffic_splits"
        \.splitTestId
        HTTP.Body.json(NetlifyContracts1.Sites.TrafficSplits.Request.Update.self)
    }
}

extension NetlifyContracts1.Sites.TrafficSplits.Publish: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "traffic_splits"
        \.splitTestId
        "publish"
    }
}

extension NetlifyContracts1.Sites.TrafficSplits.Unpublish: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "traffic_splits"
        \.splitTestId
        "unpublish"
    }
}

extension NetlifyContracts1.Sites.TrafficSplits {
    public enum Request {}
}

extension NetlifyContracts1.Sites.TrafficSplits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var branchTests: JSON?

        public init(branchTests: JSON? = nil) {
            self.branchTests = branchTests
        }
    }
}

extension NetlifyContracts1.Sites.TrafficSplits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var branchTests: JSON?

        public init(branchTests: JSON? = nil) {
            self.branchTests = branchTests
        }
    }
}
