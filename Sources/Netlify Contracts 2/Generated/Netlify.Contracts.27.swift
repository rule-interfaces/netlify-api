public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2.AgentRunners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UploadUrl: UploadUrl.Interface, Sendable {
        public protocol Interface {
            func create(_ query: NetlifyContracts2.AgentRunners.UploadUrl.Request.CreateQuery) async throws(Netlify.Failure) -> NetlifyContracts2.AgentRunners.UploadUrl.Reply.Create
        }
    }
}

extension NetlifyContracts2.AgentRunners.UploadUrl: HTTP.Interface {}

extension NetlifyContracts2.AgentRunners.UploadUrl.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agent_runners/upload_url"
        HTTP.Query.form(NetlifyContracts2.AgentRunners.UploadUrl.Request.CreateQuery.self)
    }
}

extension NetlifyContracts2.AgentRunners.UploadUrl {
    public enum Request {}
}

extension NetlifyContracts2.AgentRunners.UploadUrl.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var accountId: String
        public var filename: String
        public var contentType: String

        public init(accountId: String, filename: String, contentType: String) {
            self.accountId = accountId
            self.filename = filename
            self.contentType = contentType
        }
    }
}

extension NetlifyContracts2.AgentRunners.UploadUrl {
    public enum Reply {}
}

extension NetlifyContracts2.AgentRunners.UploadUrl.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var uploadUrl: String
        public var fileKey: String

        public init(uploadUrl: String, fileKey: String) {
            self.uploadUrl = uploadUrl
            self.fileKey = fileKey
        }
    }
}
