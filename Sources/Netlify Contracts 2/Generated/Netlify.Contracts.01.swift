public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Netlify_Types

extension NetlifyContracts2.Accounts.Env {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Value: Value.Interface, Sendable {
        public protocol Interface {
            func delete(accountId: String, key: String, id: String, _ query: NetlifyContracts2.Accounts.Env.Value.Request.DeleteQuery) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Value: HTTP.Interface {}

extension NetlifyContracts2.Accounts.Env.Value.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/accounts"
        \.accountId
        "env"
        \.key
        "value"
        \.id
        HTTP.Query.form(NetlifyContracts2.Accounts.Env.Value.Request.DeleteQuery.self)
    }
}

extension NetlifyContracts2.Accounts.Env.Value {
    public enum Request {}
}

extension NetlifyContracts2.Accounts.Env.Value.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var siteId: String?

        public init(siteId: String? = nil) {
            self.siteId = siteId
        }
    }
}
