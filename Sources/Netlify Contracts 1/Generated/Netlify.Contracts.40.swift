public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NetlifyContracts1.Sites.Database {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compute: Compute.Interface, Sendable {
        public protocol Interface {
            var settings: NetlifyContracts1.Sites.Database.Compute.Settings { get }
        }
    }
}

extension NetlifyContracts1.Sites.Database.Compute: HTTP.Interface {}
