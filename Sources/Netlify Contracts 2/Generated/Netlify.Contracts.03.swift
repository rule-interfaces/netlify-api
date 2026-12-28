public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Types: Types.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Netlify.Failure) -> [Netlify.AccountType]
        }
    }
}

extension NetlifyContracts2.Accounts.Types: HTTP.Interface {}

extension NetlifyContracts2.Accounts.Types.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/accounts/types"
    }
}
