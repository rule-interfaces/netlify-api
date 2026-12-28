public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDatabaseMigrationsResponse: Hashable, Sendable, JSON.Coded {
        public var migrations: [Netlify.DatabaseMigration]?

        public init(migrations: [Netlify.DatabaseMigration]? = nil) {
            self.migrations = migrations
        }
    }
}
