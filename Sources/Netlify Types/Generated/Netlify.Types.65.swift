public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseBranchDetail: Hashable, Sendable, JSON.Coded {
        public var branchId: String?
        public var name: String?
        public var connectionString: String?
        public var state: Netlify.DatabaseBranchDetail.State?
        public var logicalSizeBytes: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var compute: Netlify.DatabaseBranchCompute?
        public var metadata: JSON?

        public init(
            branchId: String? = nil,
            name: String? = nil,
            connectionString: String? = nil,
            state: Netlify.DatabaseBranchDetail.State? = nil,
            logicalSizeBytes: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            compute: Netlify.DatabaseBranchCompute? = nil,
            metadata: JSON? = nil
        ) {
            self.branchId = branchId
            self.name = name
            self.connectionString = connectionString
            self.state = state
            self.logicalSizeBytes = logicalSizeBytes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastActiveAt = lastActiveAt
            self.compute = compute
            self.metadata = metadata
        }
    }
}

extension Netlify.DatabaseBranchDetail.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "init": .`init`
            case "creating": .creating
            case "resetting": .resetting
            case "ready": .ready
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`init`: "init"
        case .creating: "creating"
        case .resetting: "resetting"
        case .ready: "ready"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Netlify.DatabaseBranchDetail {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `init`
        case creating
        case resetting
        case ready
        case archived
        case other(String)
    }
}
