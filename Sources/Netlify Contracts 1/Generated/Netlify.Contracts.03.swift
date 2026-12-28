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

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Functions: Functions.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String, _ query: NetlifyContracts1.Sites.Functions.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.SiteFunction]
        }
    }
}

extension NetlifyContracts1.Sites.Functions: HTTP.Interface {}

extension NetlifyContracts1.Sites.Functions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "functions"
        HTTP.Query.form(NetlifyContracts1.Sites.Functions.Request.ListQuery.self)
    }
}

extension NetlifyContracts1.Sites.Functions {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Functions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var filter: String?

        public init(filter: String? = nil) {
            self.filter = filter
        }
    }
}
