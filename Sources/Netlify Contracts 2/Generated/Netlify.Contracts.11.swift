public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Netlify_Types

extension NetlifyContracts2.Deploys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Functions: Functions.Interface, Sendable {
        public protocol Interface {
            func upload(
                deployId: String,
                name: String,
                _ query: NetlifyContracts2.Deploys.Functions.Request.UploadQuery,
                _ headers: NetlifyContracts2.Deploys.Functions.Request.UploadHeaders,
                _ request: [Byte]
            ) async throws(Netlify.Failure) -> Netlify.Function
        }
    }
}

extension NetlifyContracts2.Deploys.Functions: HTTP.Interface {}

extension NetlifyContracts2.Deploys.Functions.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/deploys"
        \.deployId
        "functions"
        \.name
        HTTP.Query.form(NetlifyContracts2.Deploys.Functions.Request.UploadQuery.self)
        HTTP.Header.record(NetlifyContracts2.Deploys.Functions.Request.UploadHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }
}

extension NetlifyContracts2.Deploys.Functions {
    public enum Request {}
}

extension NetlifyContracts2.Deploys.Functions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UploadQuery: Hashable, Sendable, Form::Form.Coded {
        public var runtime: String?
        public var invocationMode: String?
        public var timeout: Int64?
        public var size: Int64?

        public init(runtime: String? = nil, invocationMode: String? = nil, timeout: Int64? = nil, size: Int64? = nil) {
            self.runtime = runtime
            self.invocationMode = invocationMode
            self.timeout = timeout
            self.size = size
        }
    }
}

extension NetlifyContracts2.Deploys.Functions.Request {
    public struct UploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xNfRetryCount: Int64?

        public init(xNfRetryCount: Int64? = nil) {
            self.xNfRetryCount = xNfRetryCount
        }
    }
}

extension NetlifyContracts2.Deploys.Functions.Request.UploadHeaders {
    public static var names: [String] { ["X-Nf-Retry-Count"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xNfRetryCount: values.xNfRetryCount)
    }

    public var values: Values { .init(xNfRetryCount: xNfRetryCount) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension NetlifyContracts2.Deploys.Functions.Request.UploadHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("X-Nf-Retry-Count")
        public var xNfRetryCount: Int64?

        public init(xNfRetryCount: Int64? = nil) {
            self.xNfRetryCount = xNfRetryCount
        }
    }
}
