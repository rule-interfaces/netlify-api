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

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var manifest: NetlifyContracts2.Services.Manifest { get }
            func list(_ query: NetlifyContracts2.Services.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.Service]
            func get(addonName: String) async throws(Netlify.Failure) -> Netlify.Service
        }
    }
}

extension NetlifyContracts2.Services: HTTP.Interface {}

extension NetlifyContracts2.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/services"
        HTTP.Segment("")
        HTTP.Query.form(NetlifyContracts2.Services.Request.ListQuery.self)
    }
}

extension NetlifyContracts2.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/services"
        \.addonName
    }
}

extension NetlifyContracts2.Services {
    public enum Request {}
}

extension NetlifyContracts2.Services.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var search: String?

        public init(search: String? = nil) {
            self.search = search
        }
    }
}
