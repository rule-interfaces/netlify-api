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

extension NetlifyContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audit: Audit.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: NetlifyContracts2.Accounts.Audit.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.AuditLog]
        }
    }
}

extension NetlifyContracts2.Accounts.Audit: HTTP.Interface {}

extension NetlifyContracts2.Accounts.Audit.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/accounts"
        \.accountId
        "audit"
        HTTP.Query.form(NetlifyContracts2.Accounts.Audit.Request.ListQuery.self)
    }
}

extension NetlifyContracts2.Accounts.Audit {
    public enum Request {}
}

extension NetlifyContracts2.Accounts.Audit.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var query: String?
        public var logType: String?
        public var page: Int32?
        public var perPage: Int32?

        public init(query: String? = nil, logType: String? = nil, page: Int32? = nil, perPage: Int32? = nil) {
            self.query = query
            self.logType = logType
            self.page = page
            self.perPage = perPage
        }
    }
}
