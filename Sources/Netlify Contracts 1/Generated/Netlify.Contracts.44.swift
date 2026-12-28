public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Database: Database.Interface, Sendable {
        public protocol Interface {
            var branch: NetlifyContracts1.Sites.Database.Branch { get }
            var branches: NetlifyContracts1.Sites.Database.Branches { get }
            var compute: NetlifyContracts1.Sites.Database.Compute { get }
            var migrations: NetlifyContracts1.Sites.Database.Migrations { get }
            var snapshot: NetlifyContracts1.Sites.Database.Snapshot { get }
            var snapshots: NetlifyContracts1.Sites.Database.Snapshots { get }
            func get(siteId: String, _ query: NetlifyContracts1.Sites.Database.Request.GetQuery) async throws(Netlify.Failure) -> Netlify.DatabaseResponse
            func create(siteId: String, _ request: NetlifyContracts1.Sites.Database.Request.Create) async throws(Netlify.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Netlify.DatabaseResponse>
            func delete(siteId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.Database: HTTP.Interface {}

extension NetlifyContracts1.Sites.Database.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "database"
        HTTP.Query.form(NetlifyContracts1.Sites.Database.Request.GetQuery.self)
    }
}

extension NetlifyContracts1.Sites.Database.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "database"
        HTTP.Body.json(NetlifyContracts1.Sites.Database.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Netlify.DatabaseResponse.Codec>>, Netlify.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Netlify.DatabaseResponse.coder)), or: Netlify.Failure.refusal)
    }
}

extension NetlifyContracts1.Sites.Database.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "database"
    }
}

extension NetlifyContracts1.Sites.Database {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Database.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var role: NetlifyContracts1.Sites.Database.Request.GetQuery.Role?

        public init(role: NetlifyContracts1.Sites.Database.Request.GetQuery.Role? = nil) {
            self.role = role
        }
    }
}

extension NetlifyContracts1.Sites.Database.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var region: String?

        public init(region: String? = nil) {
            self.region = region
        }
    }
}

extension NetlifyContracts1.Sites.Database.Request.GetQuery.Role {
    public var description: String { rawValue }
}

extension NetlifyContracts1.Sites.Database.Request.GetQuery {
    public enum Role: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case netlifydbOwner = "netlifydb_owner"
        case netlifydbReadonly = "netlifydb_readonly"
    }
}
