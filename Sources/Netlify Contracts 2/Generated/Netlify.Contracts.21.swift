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

extension NetlifyContracts2.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tickets: Tickets.Interface, Sendable {
        public protocol Interface {
            func create(_ query: NetlifyContracts2.Oauth.Tickets.Request.CreateQuery, _ request: NetlifyContracts2.Oauth.Tickets.Request.Create) async throws(Netlify.Failure) -> Netlify.Ticket
            func get(ticketId: String) async throws(Netlify.Failure) -> Netlify.Ticket
            func exchange(ticketId: String) async throws(Netlify.Failure) -> Netlify.AccessToken
        }
    }
}

extension NetlifyContracts2.Oauth.Tickets: HTTP.Interface {}

extension NetlifyContracts2.Oauth.Tickets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/oauth/tickets"
        HTTP.Query.form(NetlifyContracts2.Oauth.Tickets.Request.CreateQuery.self)
        HTTP.Body.json(NetlifyContracts2.Oauth.Tickets.Request.Create.self)
    }
}

extension NetlifyContracts2.Oauth.Tickets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/oauth/tickets"
        \.ticketId
    }
}

extension NetlifyContracts2.Oauth.Tickets.Exchange: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/oauth/tickets"
        \.ticketId
        "exchange"
    }
}

extension NetlifyContracts2.Oauth.Tickets {
    public enum Request {}
}

extension NetlifyContracts2.Oauth.Tickets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var clientId: String

        public init(clientId: String) {
            self.clientId = clientId
        }
    }
}

extension NetlifyContracts2.Oauth.Tickets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}
