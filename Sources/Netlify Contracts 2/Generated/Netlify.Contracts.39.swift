public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AiGateway: AiGateway.Interface, Sendable {
        public protocol Interface {
            var providers: NetlifyContracts2.AiGateway.Providers { get }
        }
    }
}

extension NetlifyContracts2.AiGateway: HTTP.Interface {}
