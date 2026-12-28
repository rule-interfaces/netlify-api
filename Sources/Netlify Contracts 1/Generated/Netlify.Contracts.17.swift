public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func run(siteId: String, _ query: NetlifyContracts1.Sites.Disable.Request.RunQuery) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.Disable: HTTP.Interface {}

extension NetlifyContracts1.Sites.Disable.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "disable"
        HTTP.Query.form(NetlifyContracts1.Sites.Disable.Request.RunQuery.self)
    }
}

extension NetlifyContracts1.Sites.Disable {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Disable.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct RunQuery: Hashable, Sendable, Form::Form.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}
