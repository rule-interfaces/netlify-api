public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PluginRuns: PluginRuns.Interface, Sendable {
        public protocol Interface {
            var latest: NetlifyContracts1.Sites.PluginRuns.Latest { get }
        }
    }
}

extension NetlifyContracts1.Sites.PluginRuns: HTTP.Interface {}
