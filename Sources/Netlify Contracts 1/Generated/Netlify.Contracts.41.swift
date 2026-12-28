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

extension NetlifyContracts1.Sites.Database {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migrations: Migrations.Interface, Sendable {
        public protocol Interface {
            func get(siteId: String, _ query: NetlifyContracts1.Sites.Database.Migrations.Request.GetSiteIdQuery) async throws(Netlify.Failure) -> Netlify.ListDatabaseMigrationsResponse
            func get(siteId: String, name: String, _ query: NetlifyContracts1.Sites.Database.Migrations.Request.GetSiteIdNameQuery) async throws(Netlify.Failure) -> Netlify.DatabaseMigrationDetail
            func run(siteId: String, deployId: String, _ request: NetlifyContracts1.Sites.Database.Migrations.Request.Run) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.Database.Migrations: HTTP.Interface {}

extension NetlifyContracts1.Sites.Database.Migrations.GetSiteIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "database/migrations"
        HTTP.Query.form(NetlifyContracts1.Sites.Database.Migrations.Request.GetSiteIdQuery.self)
    }
}

extension NetlifyContracts1.Sites.Database.Migrations.GetSiteIdName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "database/migrations"
        \.name
        HTTP.Query.form(NetlifyContracts1.Sites.Database.Migrations.Request.GetSiteIdNameQuery.self)
    }
}

extension NetlifyContracts1.Sites.Database.Migrations.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "database/migrations"
        \.deployId
        HTTP.Body.json(NetlifyContracts1.Sites.Database.Migrations.Request.Run.self)
    }
}

extension NetlifyContracts1.Sites.Database.Migrations {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Database.Migrations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetSiteIdQuery: Hashable, Sendable, Form::Form.Coded {
        public var branch: String?

        public init(branch: String? = nil) {
            self.branch = branch
        }
    }
}

extension NetlifyContracts1.Sites.Database.Migrations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetSiteIdNameQuery: Hashable, Sendable, Form::Form.Coded {
        public var branch: String?

        public init(branch: String? = nil) {
            self.branch = branch
        }
    }
}

extension NetlifyContracts1.Sites.Database.Migrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var dryRun: Bool?

        public init(dryRun: Bool? = nil) {
            self.dryRun = dryRun
        }
    }
}
