public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identity: Identity.Interface, Sendable {
        public protocol Interface {
            var users: NetlifyContracts1.Sites.Identity.Users { get }
        }
    }
}

extension NetlifyContracts1.Sites.Identity: HTTP.Interface {}
