public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRunnerSession: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var agentRunnerId: String?
        public var devServerId: String?
        public var state: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var doneAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var title: String?
        public var prompt: String?
        public var agentConfig: Netlify.AgentRunnerSessionConfig?
        public var result: String?
        public var resultDiff: String?
        public var commitSha: String?
        public var deployId: String?
        public var deployUrl: String?
        public var duration: Int64?
        public var usage: Netlify.AgentRunnerSessionUsage?
        public var interactions: [String: Netlify.AgentRunnerSessionInteraction]?
        public var steps: [Netlify.AgentRunnerSessionStep]?
        public var user: Netlify.AgentRunnerUser?
        public var attachedFileKeys: [String]?
        public var resultZipFileName: String?
        public var isPublished: Bool?

        public init(
            id: String? = nil,
            agentRunnerId: String? = nil,
            devServerId: String? = nil,
            state: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            doneAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pausedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            title: String? = nil,
            prompt: String? = nil,
            agentConfig: Netlify.AgentRunnerSessionConfig? = nil,
            result: String? = nil,
            resultDiff: String? = nil,
            commitSha: String? = nil,
            deployId: String? = nil,
            deployUrl: String? = nil,
            duration: Int64? = nil,
            usage: Netlify.AgentRunnerSessionUsage? = nil,
            interactions: [String: Netlify.AgentRunnerSessionInteraction]? = nil,
            steps: [Netlify.AgentRunnerSessionStep]? = nil,
            user: Netlify.AgentRunnerUser? = nil,
            attachedFileKeys: [String]? = nil,
            resultZipFileName: String? = nil,
            isPublished: Bool? = nil
        ) {
            self.id = id
            self.agentRunnerId = agentRunnerId
            self.devServerId = devServerId
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.doneAt = doneAt
            self.pausedAt = pausedAt
            self.title = title
            self.prompt = prompt
            self.agentConfig = agentConfig
            self.result = result
            self.resultDiff = resultDiff
            self.commitSha = commitSha
            self.deployId = deployId
            self.deployUrl = deployUrl
            self.duration = duration
            self.usage = usage
            self.interactions = interactions
            self.steps = steps
            self.user = user
            self.attachedFileKeys = attachedFileKeys
            self.resultZipFileName = resultZipFileName
            self.isPublished = isPublished
        }
    }
}
