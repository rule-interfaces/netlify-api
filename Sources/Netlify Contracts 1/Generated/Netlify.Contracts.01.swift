public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites.Ssl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String, _ query: NetlifyContracts1.Sites.Ssl.Certificates.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.SniCertificate]
        }
    }
}

extension NetlifyContracts1.Sites.Ssl.Certificates: HTTP.Interface {}

extension NetlifyContracts1.Sites.Ssl.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "ssl/certificates"
        HTTP.Query.form(NetlifyContracts1.Sites.Ssl.Certificates.Request.ListQuery.self)
    }
}

extension NetlifyContracts1.Sites.Ssl.Certificates {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Ssl.Certificates.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}
