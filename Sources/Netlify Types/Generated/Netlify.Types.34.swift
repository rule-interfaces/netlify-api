public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseBranchesResponse: Hashable, Sendable, JSON.Coded {
        public var branches: [Netlify.DatabaseBranchDetail]?

        public init(branches: [Netlify.DatabaseBranchDetail]? = nil) {
            self.branches = branches
        }
    }
}
