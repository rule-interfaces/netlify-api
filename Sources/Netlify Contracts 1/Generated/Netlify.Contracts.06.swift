public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String) async throws(Netlify.Failure) -> [Netlify.File]
            func get(siteId: String, filePath: String, _ query: NetlifyContracts1.Sites.Files.Request.GetQuery) async throws(Netlify.Failure) -> Netlify.File
        }
    }
}

extension NetlifyContracts1.Sites.Files: HTTP.Interface {}

extension NetlifyContracts1.Sites.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "files"
    }
}

extension NetlifyContracts1.Sites.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "files"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(NetlifyContracts1.Sites.Files.Request.GetQuery.self)
    }
}

extension NetlifyContracts1.Sites.Files {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Files.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var raw: Bool?

        public init(raw: Bool? = nil) {
            self.raw = raw
        }
    }
}
