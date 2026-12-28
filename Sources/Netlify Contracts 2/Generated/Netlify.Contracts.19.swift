public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts2.Hooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Types: Types.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NetlifyContracts2.Hooks.Types.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.HookType]
        }
    }
}

extension NetlifyContracts2.Hooks.Types: HTTP.Interface {}

extension NetlifyContracts2.Hooks.Types.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/hooks/types"
        HTTP.Query.form(NetlifyContracts2.Hooks.Types.Request.ListQuery.self)
    }
}

extension NetlifyContracts2.Hooks.Types {
    public enum Request {}
}

extension NetlifyContracts2.Hooks.Types.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var siteId: String?

        public init(siteId: String? = nil) {
            self.siteId = siteId
        }
    }
}
