public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Netlify_Contracts_1
public import Netlify_Contracts_2

extension NetlifyContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var sites: NetlifyContracts1.Sites { get }
            var accounts: NetlifyContracts2.Accounts { get }
            var purge: NetlifyContracts2.Purge { get }
            var deploys: NetlifyContracts2.Deploys { get }
            var builds: NetlifyContracts2.Builds { get }
            var forms: NetlifyContracts2.Forms { get }
            var hooks: NetlifyContracts2.Hooks { get }
            var oauth: NetlifyContracts2.Oauth { get }
            var deployKeys: NetlifyContracts2.DeployKeys { get }
            var members: NetlifyContracts2.Members { get }
            var billing: NetlifyContracts2.Billing { get }
            var agentRunners: NetlifyContracts2.AgentRunners { get }
            var submissions: NetlifyContracts2.Submissions { get }
            var services: NetlifyContracts2.Services { get }
            var user: NetlifyContracts2.User { get }
            var dnsZones: NetlifyContracts2.DnsZones { get }
            var aiGateway: NetlifyContracts2.AiGateway { get }
        }
    }
}

extension NetlifyContracts.API: HTTP.Interface {}

extension NetlifyContracts.API {
    public typealias Sites = NetlifyContracts1.Sites
}

extension NetlifyContracts.API {
    public typealias Accounts = NetlifyContracts2.Accounts
}

extension NetlifyContracts.API {
    public typealias Purge = NetlifyContracts2.Purge
}

extension NetlifyContracts.API {
    public typealias Deploys = NetlifyContracts2.Deploys
}

extension NetlifyContracts.API {
    public typealias Builds = NetlifyContracts2.Builds
}

extension NetlifyContracts.API {
    public typealias Forms = NetlifyContracts2.Forms
}

extension NetlifyContracts.API {
    public typealias Hooks = NetlifyContracts2.Hooks
}

extension NetlifyContracts.API {
    public typealias Oauth = NetlifyContracts2.Oauth
}

extension NetlifyContracts.API {
    public typealias DeployKeys = NetlifyContracts2.DeployKeys
}

extension NetlifyContracts.API {
    public typealias Members = NetlifyContracts2.Members
}

extension NetlifyContracts.API {
    public typealias Billing = NetlifyContracts2.Billing
}

extension NetlifyContracts.API {
    public typealias AgentRunners = NetlifyContracts2.AgentRunners
}

extension NetlifyContracts.API {
    public typealias Submissions = NetlifyContracts2.Submissions
}

extension NetlifyContracts.API {
    public typealias Services = NetlifyContracts2.Services
}

extension NetlifyContracts.API {
    public typealias User = NetlifyContracts2.User
}

extension NetlifyContracts.API {
    public typealias DnsZones = NetlifyContracts2.DnsZones
}

extension NetlifyContracts.API {
    public typealias AiGateway = NetlifyContracts2.AiGateway
}
