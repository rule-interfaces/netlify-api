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

extension NetlifyContracts1.Sites.Database {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Branch: Branch.Interface, Sendable {
        public protocol Interface {
            var compute: NetlifyContracts1.Sites.Database.Branch.Compute { get }
            func create(
                siteId: String,
                _ request: NetlifyContracts1.Sites.Database.Branch.Request.Create
            ) async throws(Netlify.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Netlify.DatabaseBranchResponse>
            func get(siteId: String, branchId: String, _ query: NetlifyContracts1.Sites.Database.Branch.Request.GetQuery) async throws(Netlify.Failure) -> Netlify.DatabaseBranchResponse
            func delete(siteId: String, branchId: String) async throws(Netlify.Failure)
            func reset(
                siteId: String,
                branchId: String,
                _ query: NetlifyContracts1.Sites.Database.Branch.Request.ResetQuery,
                _ request: NetlifyContracts1.Sites.Database.Branch.Request.Reset
            ) async throws(Netlify.Failure) -> Netlify.ResetDatabaseBranchResponse
        }
    }
}

extension NetlifyContracts1.Sites.Database.Branch: HTTP.Interface {}

extension NetlifyContracts1.Sites.Database.Branch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "database/branch"
        HTTP.Body.json(NetlifyContracts1.Sites.Database.Branch.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Netlify.DatabaseBranchResponse.Codec>>, Netlify.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Netlify.DatabaseBranchResponse.coder)), or: Netlify.Failure.refusal)
    }
}

extension NetlifyContracts1.Sites.Database.Branch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "database/branch"
        \.branchId
        HTTP.Query.form(NetlifyContracts1.Sites.Database.Branch.Request.GetQuery.self)
    }
}

extension NetlifyContracts1.Sites.Database.Branch.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "database/branch"
        \.branchId
    }
}

extension NetlifyContracts1.Sites.Database.Branch.Reset: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "database/branch"
        \.branchId
        "reset"
        HTTP.Query.form(NetlifyContracts1.Sites.Database.Branch.Request.ResetQuery.self)
        HTTP.Body.json(NetlifyContracts1.Sites.Database.Branch.Request.Reset.self)
    }
}

extension NetlifyContracts1.Sites.Database.Branch {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Database.Branch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var branchId: String
        public var parentBranchId: String?
        public var metadata: JSON?

        public init(branchId: String, parentBranchId: String? = nil, metadata: JSON? = nil) {
            self.branchId = branchId
            self.parentBranchId = parentBranchId
            self.metadata = metadata
        }
    }
}

extension NetlifyContracts1.Sites.Database.Branch.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var role: NetlifyContracts1.Sites.Database.Branch.Request.GetQuery.Role?

        public init(role: NetlifyContracts1.Sites.Database.Branch.Request.GetQuery.Role? = nil) {
            self.role = role
        }
    }
}

extension NetlifyContracts1.Sites.Database.Branch.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ResetQuery: Hashable, Sendable, Form::Form.Coded {
        public var force: Bool?
        public var role: NetlifyContracts1.Sites.Database.Branch.Request.ResetQuery.Role?

        public init(force: Bool? = nil, role: NetlifyContracts1.Sites.Database.Branch.Request.ResetQuery.Role? = nil) {
            self.force = force
            self.role = role
        }
    }
}

extension NetlifyContracts1.Sites.Database.Branch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reset: Hashable, Sendable, JSON.Coded {
        public var sourceBranchId: String?

        public init(sourceBranchId: String? = nil) {
            self.sourceBranchId = sourceBranchId
        }
    }
}

extension NetlifyContracts1.Sites.Database.Branch.Request.GetQuery.Role {
    public var description: String { rawValue }
}

extension NetlifyContracts1.Sites.Database.Branch.Request.GetQuery {
    public enum Role: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case netlifydbOwner = "netlifydb_owner"
        case netlifydbReadonly = "netlifydb_readonly"
    }
}

extension NetlifyContracts1.Sites.Database.Branch.Request.ResetQuery.Role {
    public var description: String { rawValue }
}

extension NetlifyContracts1.Sites.Database.Branch.Request.ResetQuery {
    public enum Role: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case netlifydbOwner = "netlifydb_owner"
        case netlifydbReadonly = "netlifydb_readonly"
    }
}
