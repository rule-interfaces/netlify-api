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

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Submissions: Submissions.Interface, Sendable {
        public protocol Interface {
            func list(submissionId: String, _ query: NetlifyContracts2.Submissions.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.Submission]
            func delete(submissionId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts2.Submissions: HTTP.Interface {}

extension NetlifyContracts2.Submissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/submissions"
        \.submissionId
        HTTP.Query.form(NetlifyContracts2.Submissions.Request.ListQuery.self)
    }
}

extension NetlifyContracts2.Submissions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/submissions"
        \.submissionId
    }
}

extension NetlifyContracts2.Submissions {
    public enum Request {}
}

extension NetlifyContracts2.Submissions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var query: String?
        public var page: Int32?
        public var perPage: Int32?

        public init(query: String? = nil, page: Int32? = nil, perPage: Int32? = nil) {
            self.query = query
            self.page = page
            self.perPage = perPage
        }
    }
}
