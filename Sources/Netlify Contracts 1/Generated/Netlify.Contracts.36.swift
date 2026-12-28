public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NetlifyContracts1.Sites.Database.Branch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compute: Compute.Interface, Sendable {
        public protocol Interface {
            var settings: NetlifyContracts1.Sites.Database.Branch.Compute.Settings { get }
        }
    }
}

extension NetlifyContracts1.Sites.Database.Branch.Compute: HTTP.Interface {}
