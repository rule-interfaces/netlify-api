public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forms: Forms.Interface, Sendable {
        public protocol Interface {
            var submissions: NetlifyContracts2.Forms.Submissions { get }
        }
    }
}

extension NetlifyContracts2.Forms: HTTP.Interface {}
