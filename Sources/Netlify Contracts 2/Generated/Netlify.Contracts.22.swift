public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var tickets: NetlifyContracts2.Oauth.Tickets { get }
        }
    }
}

extension NetlifyContracts2.Oauth: HTTP.Interface {}
