public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Netlify_Types

extension NetlifyContracts2.AgentRunners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Diff: Diff.Interface, Sendable {
        public protocol Interface {
            func get(agentRunnerId: String, _ query: NetlifyContracts2.AgentRunners.Diff.Request.GetQuery) async throws(Netlify.Failure) -> String
        }
    }
}

extension NetlifyContracts2.AgentRunners.Diff: HTTP.Interface {}

extension NetlifyContracts2.AgentRunners.Diff.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/agent_runners"
        \.agentRunnerId
        "diff"
        HTTP.Query.form(NetlifyContracts2.AgentRunners.Diff.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Netlify.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Netlify.Failure.refusal)
    }
}

extension NetlifyContracts2.AgentRunners.Diff {
    public enum Request {}
}

extension NetlifyContracts2.AgentRunners.Diff.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var page: Int32?
        public var perPage: Int32?
        public var stripBinary: Bool?

        public init(page: Int32? = nil, perPage: Int32? = nil, stripBinary: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.stripBinary = stripBinary
        }
    }
}
