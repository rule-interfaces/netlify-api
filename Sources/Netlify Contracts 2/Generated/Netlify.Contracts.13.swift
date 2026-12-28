public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Netlify_Types

extension NetlifyContracts2.Deploys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EdgeFunctions: EdgeFunctions.Interface, Sendable {
        public protocol Interface {
            func upload(deployId: String, codeSha: String, _ headers: NetlifyContracts2.Deploys.EdgeFunctions.Request.UploadHeaders, _ request: [Byte]) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts2.Deploys.EdgeFunctions: HTTP.Interface {}

extension NetlifyContracts2.Deploys.EdgeFunctions.Upload: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/deploys"
        \.deployId
        "edge_functions"
        \.codeSha
        HTTP.Header.record(NetlifyContracts2.Deploys.EdgeFunctions.Request.UploadHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension NetlifyContracts2.Deploys.EdgeFunctions {
    public enum Request {}
}

extension NetlifyContracts2.Deploys.EdgeFunctions.Request {
    public struct UploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xNfRetryCount: Int64?

        public init(xNfRetryCount: Int64? = nil) {
            self.xNfRetryCount = xNfRetryCount
        }
    }
}

extension NetlifyContracts2.Deploys.EdgeFunctions.Request.UploadHeaders {
    public static var names: [String] { ["X-Nf-Retry-Count"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xNfRetryCount: values.xNfRetryCount)
    }

    public var values: Values { .init(xNfRetryCount: xNfRetryCount) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension NetlifyContracts2.Deploys.EdgeFunctions.Request.UploadHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Nf-Retry-Count")
        public var xNfRetryCount: Int64?

        public init(xNfRetryCount: Int64? = nil) {
            self.xNfRetryCount = xNfRetryCount
        }
    }
}
