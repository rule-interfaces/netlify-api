public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NetlifyContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiGateway: AiGateway.Interface, Sendable {
        public protocol Interface {
            var token: NetlifyContracts2.Accounts.AiGateway.Token { get }
        }
    }
}

extension NetlifyContracts2.Accounts.AiGateway: HTTP.Interface {}
