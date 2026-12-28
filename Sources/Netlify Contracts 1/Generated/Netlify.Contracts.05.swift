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
    public struct Submissions: Submissions.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String, _ query: NetlifyContracts1.Sites.Submissions.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.Submission]
        }
    }
}

extension NetlifyContracts1.Sites.Submissions: HTTP.Interface {}

extension NetlifyContracts1.Sites.Submissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "submissions"
        HTTP.Query.form(NetlifyContracts1.Sites.Submissions.Request.ListQuery.self)
    }
}

extension NetlifyContracts1.Sites.Submissions {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Submissions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var page: Int32?
        public var perPage: Int32?

        public init(page: Int32? = nil, perPage: Int32? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}
