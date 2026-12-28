public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ssl: Ssl.Interface, Sendable {
        public protocol Interface {
            var certificates: NetlifyContracts1.Sites.Ssl.Certificates { get }
            func get(siteId: String) async throws(Netlify.Failure) -> Netlify.SniCertificate
            func create(siteId: String, _ query: NetlifyContracts1.Sites.Ssl.Request.CreateQuery) async throws(Netlify.Failure) -> Netlify.SniCertificate
        }
    }
}

extension NetlifyContracts1.Sites.Ssl: HTTP.Interface {}

extension NetlifyContracts1.Sites.Ssl.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "ssl"
    }
}

extension NetlifyContracts1.Sites.Ssl.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "ssl"
        HTTP.Query.form(NetlifyContracts1.Sites.Ssl.Request.CreateQuery.self)
    }
}

extension NetlifyContracts1.Sites.Ssl {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Ssl.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var certificate: String?
        public var key: String?
        public var caCertificates: String?

        public init(certificate: String? = nil, key: String? = nil, caCertificates: String? = nil) {
            self.certificate = certificate
            self.key = key
            self.caCertificates = caCertificates
        }
    }
}
