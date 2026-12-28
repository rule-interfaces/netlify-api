public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hooks: Hooks.Interface, Sendable {
        public protocol Interface {
            var types: NetlifyContracts2.Hooks.Types { get }
            func list(_ query: NetlifyContracts2.Hooks.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.Hook]
            func create(_ query: NetlifyContracts2.Hooks.Request.CreateQuery, _ request: NetlifyContracts2.Hooks.Request.Create) async throws(Netlify.Failure) -> Netlify.Hook
            func get(hookId: String) async throws(Netlify.Failure) -> Netlify.Hook
            func update(hookId: String, _ request: NetlifyContracts2.Hooks.Request.Update) async throws(Netlify.Failure) -> Netlify.Hook
            func delete(hookId: String) async throws(Netlify.Failure)
            func enable(hookId: String) async throws(Netlify.Failure) -> Netlify.Hook
        }
    }
}

extension NetlifyContracts2.Hooks: HTTP.Interface {}

extension NetlifyContracts2.Hooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/hooks"
        HTTP.Query.form(NetlifyContracts2.Hooks.Request.ListQuery.self)
    }
}

extension NetlifyContracts2.Hooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/hooks"
        HTTP.Query.form(NetlifyContracts2.Hooks.Request.CreateQuery.self)
        HTTP.Body.json(NetlifyContracts2.Hooks.Request.Create.self)
    }
}

extension NetlifyContracts2.Hooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/hooks/types")
        "api/v1/hooks"
        \.hookId
    }
}

extension NetlifyContracts2.Hooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/hooks"
        \.hookId
        HTTP.Body.json(NetlifyContracts2.Hooks.Request.Update.self)
    }
}

extension NetlifyContracts2.Hooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/hooks"
        \.hookId
    }
}

extension NetlifyContracts2.Hooks.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/hooks"
        \.hookId
        "enable"
    }
}

extension NetlifyContracts2.Hooks {
    public enum Request {}
}

extension NetlifyContracts2.Hooks.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var siteId: String
        public var formId: String?
        public var event: String?

        public init(siteId: String, formId: String? = nil, event: String? = nil) {
            self.siteId = siteId
            self.formId = formId
            self.event = event
        }
    }
}

extension NetlifyContracts2.Hooks.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var siteId: String

        public init(siteId: String) {
            self.siteId = siteId
        }
    }
}

extension NetlifyContracts2.Hooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var siteId: String?
        public var type: String?
        public var event: String?
        public var data: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var disabled: Bool?

        public init(
            id: String? = nil,
            siteId: String? = nil,
            type: String? = nil,
            event: String? = nil,
            data: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            disabled: Bool? = nil
        ) {
            self.id = id
            self.siteId = siteId
            self.type = type
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.disabled = disabled
        }
    }
}

extension NetlifyContracts2.Hooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var siteId: String?
        public var type: String?
        public var event: String?
        public var data: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var disabled: Bool?

        public init(
            id: String? = nil,
            siteId: String? = nil,
            type: String? = nil,
            event: String? = nil,
            data: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            disabled: Bool? = nil
        ) {
            self.id = id
            self.siteId = siteId
            self.type = type
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.disabled = disabled
        }
    }
}
