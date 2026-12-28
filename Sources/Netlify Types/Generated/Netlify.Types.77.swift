public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseBranchCompute: Hashable, Sendable, JSON.Coded {
        public var currentState: Netlify.DatabaseBranchCompute.CurrentState?
        public var autoscalingLimitMinCu: Double?
        public var autoscalingLimitMaxCu: Double?
        public var suspendTimeoutSeconds: Int64?
        public var lastActive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            currentState: Netlify.DatabaseBranchCompute.CurrentState? = nil,
            autoscalingLimitMinCu: Double? = nil,
            autoscalingLimitMaxCu: Double? = nil,
            suspendTimeoutSeconds: Int64? = nil,
            lastActive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.currentState = currentState
            self.autoscalingLimitMinCu = autoscalingLimitMinCu
            self.autoscalingLimitMaxCu = autoscalingLimitMaxCu
            self.suspendTimeoutSeconds = suspendTimeoutSeconds
            self.lastActive = lastActive
        }
    }
}

extension Netlify.DatabaseBranchCompute.CurrentState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "idle": .idle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .idle: "idle"
        case .other(let value): value
        }
    }
}

extension Netlify.DatabaseBranchCompute {
    public enum CurrentState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case idle
        case other(String)
    }
}
