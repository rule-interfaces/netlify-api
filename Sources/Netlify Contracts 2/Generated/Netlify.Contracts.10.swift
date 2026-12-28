public import Byte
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

extension NetlifyContracts2.Deploys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func list(deployId: String) async throws(Netlify.Failure) -> [Netlify.File]
            func get(deployId: String, path: String, _ query: NetlifyContracts2.Deploys.Files.Request.GetQuery) async throws(Netlify.Failure) -> Netlify.File
            func upload(deployId: String, path: String, _ query: NetlifyContracts2.Deploys.Files.Request.UploadQuery, _ request: [Byte]) async throws(Netlify.Failure) -> Netlify.File
        }
    }
}

extension NetlifyContracts2.Deploys.Files: HTTP.Interface {}

extension NetlifyContracts2.Deploys.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/deploys"
        \.deployId
        "files"
    }
}

extension NetlifyContracts2.Deploys.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/deploys"
        \.deployId
        "files"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(NetlifyContracts2.Deploys.Files.Request.GetQuery.self)
    }
}

extension NetlifyContracts2.Deploys.Files.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/deploys"
        \.deployId
        "files"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(NetlifyContracts2.Deploys.Files.Request.UploadQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension NetlifyContracts2.Deploys.Files {
    public enum Request {}
}

extension NetlifyContracts2.Deploys.Files.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var raw: Bool?

        public init(raw: Bool? = nil) {
            self.raw = raw
        }
    }
}

extension NetlifyContracts2.Deploys.Files.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UploadQuery: Hashable, Sendable, Form::Form.Coded {
        public var size: Int64?

        public init(size: Int64? = nil) {
            self.size = size
        }
    }
}
