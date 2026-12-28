public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Netlify.Failure) -> NetlifyContracts2.AiGateway.Providers.Reply.Get
        }
    }
}

extension NetlifyContracts2.AiGateway.Providers: HTTP.Interface {}

extension NetlifyContracts2.AiGateway.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/ai-gateway/providers"
    }
}

extension NetlifyContracts2.AiGateway.Providers {
    public enum Reply {}
}

extension NetlifyContracts2.AiGateway.Providers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var providers: [String: Netlify.ProviderDefinition]?

        public init(providers: [String: Netlify.ProviderDefinition]? = nil) {
            self.providers = providers
        }
    }
}
