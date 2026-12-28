public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseSnapshot: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var sourceBranchId: String?
        public var manual: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: Netlify.DatabaseSnapshotMetadata?

        public init(
            id: String? = nil,
            sourceBranchId: String? = nil,
            manual: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: Netlify.DatabaseSnapshotMetadata? = nil
        ) {
            self.id = id
            self.sourceBranchId = sourceBranchId
            self.manual = manual
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.timestamp = timestamp
            self.metadata = metadata
        }
    }
}
