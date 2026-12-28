public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseSnapshotMetadata: Hashable, Sendable, JSON.Coded {
        public var deploy: JSON?
        public var source: String?

        public init(deploy: JSON? = nil, source: String? = nil) {
            self.deploy = deploy
            self.source = source
        }
    }
}
