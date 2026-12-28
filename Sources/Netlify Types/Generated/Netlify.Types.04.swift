public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submission: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var number: Int32?
        public var email: String?
        public var name: String?
        public var firstName: String?
        public var lastName: String?
        public var company: String?
        public var summary: String?
        public var body: String?
        public var data: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var siteUrl: String?

        public init(
            id: String? = nil,
            number: Int32? = nil,
            email: String? = nil,
            name: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            company: String? = nil,
            summary: String? = nil,
            body: String? = nil,
            data: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            siteUrl: String? = nil
        ) {
            self.id = id
            self.number = number
            self.email = email
            self.name = name
            self.firstName = firstName
            self.lastName = lastName
            self.company = company
            self.summary = summary
            self.body = body
            self.data = data
            self.createdAt = createdAt
            self.siteUrl = siteUrl
        }
    }
}
