public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String, _ query: NetlifyContracts1.Sites.Builds.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.Build]
            func create(
                siteId: String,
                _ query: NetlifyContracts1.Sites.Builds.Request.CreateQuery,
                _ request: NetlifyContracts1.Sites.Builds.Request.Create
            ) async throws(Netlify.Failure) -> Netlify.Build
        }
    }
}

extension NetlifyContracts1.Sites.Builds: HTTP.Interface {}

extension NetlifyContracts1.Sites.Builds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "builds"
        HTTP.Query.form(NetlifyContracts1.Sites.Builds.Request.ListQuery.self)
    }
}

extension NetlifyContracts1.Sites.Builds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "builds"
        HTTP.Query.form(NetlifyContracts1.Sites.Builds.Request.CreateQuery.self)
        HTTP.Body.multipart(NetlifyContracts1.Sites.Builds.Request.Create.self)
    }
}

extension NetlifyContracts1.Sites.Builds {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Builds.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var sha: String?
        public var page: Int32?
        public var perPage: Int32?

        public init(sha: String? = nil, page: Int32? = nil, perPage: Int32? = nil) {
            self.sha = sha
            self.page = page
            self.perPage = perPage
        }
    }
}

extension NetlifyContracts1.Sites.Builds.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var branch: String?
        public var clearCache: Bool?
        public var commitSha: String?
        public var draft: Bool?
        public var image: String?
        public var reviewId: Int64?
        public var templateId: String?
        public var title: String?

        public init(
            branch: String? = nil,
            clearCache: Bool? = nil,
            commitSha: String? = nil,
            draft: Bool? = nil,
            image: String? = nil,
            reviewId: Int64? = nil,
            templateId: String? = nil,
            title: String? = nil
        ) {
            self.branch = branch
            self.clearCache = clearCache
            self.commitSha = commitSha
            self.draft = draft
            self.image = image
            self.reviewId = reviewId
            self.templateId = templateId
            self.title = title
        }
    }
}

extension NetlifyContracts1.Sites.Builds.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var zip: HTTP.Body.Multipart.File?

        public init(zip: HTTP.Body.Multipart.File? = nil) {
            self.zip = zip
        }
    }
}

extension NetlifyContracts1.Sites.Builds.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(zip: files["zip"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["zip"] = zip.map { [$0] }
        return parts
    }
}

extension NetlifyContracts1.Sites.Builds.Request.Create {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {

        public init() {
        }
    }
}
