public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(accountSlug: String) async throws(Netlify.Failure) -> [Netlify.Member]
            func create(accountSlug: String, _ request: NetlifyContracts2.Members.Request.Create) async throws(Netlify.Failure) -> [Netlify.Member]
            func get(accountSlug: String, memberId: String) async throws(Netlify.Failure) -> Netlify.Member
            func update(accountSlug: String, memberId: String, _ request: NetlifyContracts2.Members.Request.Update) async throws(Netlify.Failure) -> Netlify.Member
            func delete(accountSlug: String, memberId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts2.Members: HTTP.Interface {}

extension NetlifyContracts2.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api/v1/accounts/{}",
            "api/v1/agent_runners/{}",
            "api/v1/builds/{}",
            "api/v1/deploy_keys/{}",
            "api/v1/deploys/{}",
            "api/v1/dns_zones/{}",
            "api/v1/hooks/{}",
            "api/v1/services/{}",
            "api/v1/sites/{}",
            "api/v1/submissions/{}"
        )
        "api/v1"
        \.accountSlug
        "members"
    }
}

extension NetlifyContracts2.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1"
        \.accountSlug
        "members"
        HTTP.Body.json(NetlifyContracts2.Members.Request.Create.self)
    }
}

extension NetlifyContracts2.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api/v1/accounts/{}/audit",
            "api/v1/accounts/{}/env",
            "api/v1/agent_runners/{}/diff",
            "api/v1/agent_runners/{}/sessions",
            "api/v1/deploys/{}/files",
            "api/v1/dns_zones/{}/dns_records",
            "api/v1/forms/{}/submissions",
            "api/v1/services/{}/manifest",
            "api/v1/sites/{}/agent_runner_hooks",
            "api/v1/sites/{}/assets",
            "api/v1/sites/{}/build_hooks",
            "api/v1/sites/{}/builds",
            "api/v1/sites/{}/database",
            "api/v1/sites/{}/deployed-branches",
            "api/v1/sites/{}/deploys",
            "api/v1/sites/{}/dev_server_hooks",
            "api/v1/sites/{}/dev_servers",
            "api/v1/sites/{}/dns",
            "api/v1/sites/{}/env",
            "api/v1/sites/{}/files",
            "api/v1/sites/{}/forms",
            "api/v1/sites/{}/functions",
            "api/v1/sites/{}/metadata",
            "api/v1/sites/{}/service-instances",
            "api/v1/sites/{}/snippets",
            "api/v1/sites/{}/ssl",
            "api/v1/sites/{}/submissions",
            "api/v1/sites/{}/traffic_splits"
        )
        "api/v1"
        \.accountSlug
        "members"
        \.memberId
    }
}

extension NetlifyContracts2.Members.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except(
            "api/v1/dns_zones/{}/transfer",
            "api/v1/sites/{}/disable",
            "api/v1/sites/{}/dns",
            "api/v1/sites/{}/enable",
            "api/v1/sites/{}/metadata",
            "api/v1/sites/{}/rollback",
            "api/v1/sites/{}/unlink_repo"
        )
        "api/v1"
        \.accountSlug
        "members"
        \.memberId
        HTTP.Body.json(NetlifyContracts2.Members.Request.Update.self)
    }
}

extension NetlifyContracts2.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("api/v1/sites/{}/database", "api/v1/sites/{}/dev_servers")
        "api/v1"
        \.accountSlug
        "members"
        \.memberId
    }
}

extension NetlifyContracts2.Members {
    public enum Request {}
}

extension NetlifyContracts2.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var role: NetlifyContracts2.Members.Request.Create.Role?
        public var email: String?

        public init(role: NetlifyContracts2.Members.Request.Create.Role? = nil, email: String? = nil) {
            self.role = role
            self.email = email
        }
    }
}

extension NetlifyContracts2.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var role: NetlifyContracts2.Members.Request.Update.Role?
        public var siteAccess: NetlifyContracts2.Members.Request.Update.SiteAccess?
        public var siteIds: [String]?

        public init(role: NetlifyContracts2.Members.Request.Update.Role? = nil, siteAccess: NetlifyContracts2.Members.Request.Update.SiteAccess? = nil, siteIds: [String]? = nil) {
            self.role = role
            self.siteAccess = siteAccess
            self.siteIds = siteIds
        }
    }
}

extension NetlifyContracts2.Members.Request.Create.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Owner": .owner
            case "Developer": .developer
            case "Billing Admin": .billingAdmin
            case "Reviewer": .reviewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "Owner"
        case .developer: "Developer"
        case .billingAdmin: "Billing Admin"
        case .reviewer: "Reviewer"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts2.Members.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case developer
        case billingAdmin
        case reviewer
        case other(String)
    }
}

extension NetlifyContracts2.Members.Request.Update.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Owner": .owner
            case "Developer": .developer
            case "Billing Admin": .billingAdmin
            case "Reviewer": .reviewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "Owner"
        case .developer: "Developer"
        case .billingAdmin: "Billing Admin"
        case .reviewer: "Reviewer"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts2.Members.Request.Update.SiteAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "none": .none
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .none: "none"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts2.Members.Request.Update {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case developer
        case billingAdmin
        case reviewer
        case other(String)
    }
}

extension NetlifyContracts2.Members.Request.Update {
    public enum SiteAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case none
        case selected
        case other(String)
    }
}
