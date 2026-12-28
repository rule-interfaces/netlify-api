public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiGateway: AiGateway.Interface, Sendable {
        public protocol Interface {
            var token: NetlifyContracts1.Sites.AiGateway.Token { get }
        }
    }
}

extension NetlifyContracts1.Sites.AiGateway: HTTP.Interface {}
