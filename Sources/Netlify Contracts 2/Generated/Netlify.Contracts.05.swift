public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Netlify_Types

extension NetlifyContracts2.Accounts.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Netlify.Failure) -> Netlify.AiGatewayToken
        }
    }
}

extension NetlifyContracts2.Accounts.AiGateway.Token: HTTP.Interface {}

extension NetlifyContracts2.Accounts.AiGateway.Token.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/accounts"
        \.accountId
        "ai-gateway/token"
    }
}
