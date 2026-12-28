public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseSnapshotsResponse: Hashable, Sendable, JSON.Coded {
        public var snapshots: [Netlify.DatabaseSnapshot]?

        public init(snapshots: [Netlify.DatabaseSnapshot]? = nil) {
            self.snapshots = snapshots
        }
    }
}
