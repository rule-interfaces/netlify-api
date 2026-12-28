public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var instances: NetlifyContracts1.Sites.Services.Instances { get }
        }
    }
}

extension NetlifyContracts1.Sites.Services: HTTP.Interface {}
