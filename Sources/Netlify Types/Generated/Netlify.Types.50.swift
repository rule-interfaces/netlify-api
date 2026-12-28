public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildStatus: Hashable, Sendable, JSON.Coded {
        public var active: Int64?
        public var pendingConcurrency: Int64?
        public var enqueued: Int64?
        public var buildCount: Int64?
        public var minutes: Netlify.BuildStatus.Minutes?

        public init(active: Int64? = nil, pendingConcurrency: Int64? = nil, enqueued: Int64? = nil, buildCount: Int64? = nil, minutes: Netlify.BuildStatus.Minutes? = nil) {
            self.active = active
            self.pendingConcurrency = pendingConcurrency
            self.enqueued = enqueued
            self.buildCount = buildCount
            self.minutes = minutes
        }
    }
}

extension Netlify.BuildStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Minutes: Hashable, Sendable, JSON.Coded {
        public var current: Int64?
        public var currentAverageSec: Int64?
        public var previous: Int64?
        public var periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var includedMinutes: String?
        public var includedMinutesWithPacks: String?

        public init(
            current: Int64? = nil,
            currentAverageSec: Int64? = nil,
            previous: Int64? = nil,
            periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            includedMinutes: String? = nil,
            includedMinutesWithPacks: String? = nil
        ) {
            self.current = current
            self.currentAverageSec = currentAverageSec
            self.previous = previous
            self.periodStartDate = periodStartDate
            self.periodEndDate = periodEndDate
            self.lastUpdatedAt = lastUpdatedAt
            self.includedMinutes = includedMinutes
            self.includedMinutesWithPacks = includedMinutesWithPacks
        }
    }
}
