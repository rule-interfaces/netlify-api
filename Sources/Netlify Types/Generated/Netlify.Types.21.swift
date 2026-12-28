public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plugin: Hashable, Sendable, JSON.Coded {
        public var package: String?
        public var pinnedVersion: String?

        public init(package: String? = nil, pinnedVersion: String? = nil) {
            self.package = package
            self.pinnedVersion = pinnedVersion
        }
    }
}
