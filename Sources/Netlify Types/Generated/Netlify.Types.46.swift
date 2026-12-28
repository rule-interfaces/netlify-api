public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLog: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var accountId: String?
        public var payload: Netlify.AuditLog.Payload?

        public init(id: String? = nil, accountId: String? = nil, payload: Netlify.AuditLog.Payload? = nil) {
            self.id = id
            self.accountId = accountId
            self.payload = payload
        }
    }
}

extension Netlify.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var actorId: String?
        public var actorName: String?
        public var actorEmail: String?
        public var action: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var logType: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            actorId: String? = nil,
            actorName: String? = nil,
            actorEmail: String? = nil,
            action: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            logType: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.actorId = actorId
            self.actorName = actorName
            self.actorEmail = actorEmail
            self.action = action
            self.timestamp = timestamp
            self.logType = logType
            self.additional = additional
        }
    }
}
