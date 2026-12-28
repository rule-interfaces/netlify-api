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

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            var status: NetlifyContracts2.Builds.Status { get }
            func get(buildId: String) async throws(Netlify.Failure) -> Netlify.Build
            func log(buildId: String, _ request: NetlifyContracts2.Builds.Request.Log) async throws(Netlify.Failure)
            func start(buildId: String, _ query: NetlifyContracts2.Builds.Request.StartQuery) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts2.Builds: HTTP.Interface {}

extension NetlifyContracts2.Builds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/builds"
        \.buildId
    }
}

extension NetlifyContracts2.Builds.Log: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/builds"
        \.buildId
        "log"
        HTTP.Body.json(NetlifyContracts2.Builds.Request.Log.self)
    }
}

extension NetlifyContracts2.Builds.Start: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/builds"
        \.buildId
        "start"
        HTTP.Query.form(NetlifyContracts2.Builds.Request.StartQuery.self)
    }
}

extension NetlifyContracts2.Builds {
    public enum Request {}
}

extension NetlifyContracts2.Builds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var error: Bool?
        public var section: NetlifyContracts2.Builds.Request.Log.Section?

        public init(message: String? = nil, error: Bool? = nil, section: NetlifyContracts2.Builds.Request.Log.Section? = nil) {
            self.message = message
            self.error = error
            self.section = section
        }
    }
}

extension NetlifyContracts2.Builds.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct StartQuery: Hashable, Sendable, Form::Form.Coded {
        public var buildbotVersion: String?
        public var buildVersion: String?
        public var taskId: String?

        public init(buildbotVersion: String? = nil, buildVersion: String? = nil, taskId: String? = nil) {
            self.buildbotVersion = buildbotVersion
            self.buildVersion = buildVersion
            self.taskId = taskId
        }
    }
}

extension NetlifyContracts2.Builds.Request.Log.Section {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "building": .building
            case "deploying": .deploying
            case "cleanup": .cleanup
            case "postprocessing": .postprocessing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .building: "building"
        case .deploying: "deploying"
        case .cleanup: "cleanup"
        case .postprocessing: "postprocessing"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts2.Builds.Request.Log {
    public enum Section: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case building
        case deploying
        case cleanup
        case postprocessing
        case other(String)
    }
}
