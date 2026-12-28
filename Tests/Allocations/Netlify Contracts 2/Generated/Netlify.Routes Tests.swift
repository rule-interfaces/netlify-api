#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Netlify_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("NetlifyContracts2.Accounts.Env.Value.Delete.route", expected: 4) { Benchmark.consume(NetlifyContracts2.Accounts.Env.Value.Delete.route) }
            Self.record("NetlifyContracts2.Accounts.Env.List.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Accounts.Env.List.route) }
            Self.record("NetlifyContracts2.Accounts.Env.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Accounts.Env.Create.route) }
            Self.record("NetlifyContracts2.Accounts.Env.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Accounts.Env.Get.route) }
            Self.record("NetlifyContracts2.Accounts.Env.Replace.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Accounts.Env.Replace.route) }
            Self.record("NetlifyContracts2.Accounts.Env.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Accounts.Env.Update.route) }
            Self.record("NetlifyContracts2.Accounts.Env.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Accounts.Env.Delete.route) }
            Self.record("NetlifyContracts2.Accounts.Types.List.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Accounts.Types.List.route) }
            Self.record("NetlifyContracts2.Accounts.Audit.List.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Accounts.Audit.List.route) }
            Self.record("NetlifyContracts2.Accounts.AiGateway.Token.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Accounts.AiGateway.Token.Get.route) }
            Self.record("NetlifyContracts2.Accounts.List.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Accounts.List.route) }
            Self.record("NetlifyContracts2.Accounts.Create.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Accounts.Create.route) }
            Self.record("NetlifyContracts2.Accounts.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Accounts.Get.route) }
            Self.record("NetlifyContracts2.Accounts.Update.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Accounts.Update.route) }
            Self.record("NetlifyContracts2.Accounts.Delete.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Accounts.Delete.route) }
            Self.record("NetlifyContracts2.Purge.Create.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Purge.Create.route) }
            Self.record("NetlifyContracts2.Deploys.ValidationsReport.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Deploys.ValidationsReport.Update.route) }
            Self.record("NetlifyContracts2.Deploys.Files.List.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Deploys.Files.List.route) }
            Self.record("NetlifyContracts2.Deploys.Files.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Deploys.Files.Get.route) }
            Self.record("NetlifyContracts2.Deploys.Files.Upload.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Deploys.Files.Upload.route) }
            Self.record("NetlifyContracts2.Deploys.Functions.Upload.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Deploys.Functions.Upload.route) }
            Self.record("NetlifyContracts2.Deploys.Server.Upload.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Deploys.Server.Upload.route) }
            Self.record("NetlifyContracts2.Deploys.EdgeFunctions.Upload.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Deploys.EdgeFunctions.Upload.route) }
            Self.record("NetlifyContracts2.Deploys.Cancel.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Deploys.Cancel.route) }
            Self.record("NetlifyContracts2.Deploys.Get.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Deploys.Get.route) }
            Self.record("NetlifyContracts2.Deploys.Delete.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Deploys.Delete.route) }
            Self.record("NetlifyContracts2.Deploys.Lock.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Deploys.Lock.route) }
            Self.record("NetlifyContracts2.Deploys.Unlock.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Deploys.Unlock.route) }
            Self.record("NetlifyContracts2.Deploys.CreatePluginRun.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Deploys.CreatePluginRun.route) }
            Self.record("NetlifyContracts2.Builds.Status.List.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Builds.Status.List.route) }
            Self.record("NetlifyContracts2.Builds.Get.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Builds.Get.route) }
            Self.record("NetlifyContracts2.Builds.Log.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Builds.Log.route) }
            Self.record("NetlifyContracts2.Builds.Start.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Builds.Start.route) }
            Self.record("NetlifyContracts2.Forms.Submissions.List.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Forms.Submissions.List.route) }
            Self.record("NetlifyContracts2.Hooks.Types.List.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Hooks.Types.List.route) }
            Self.record("NetlifyContracts2.Hooks.List.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Hooks.List.route) }
            Self.record("NetlifyContracts2.Hooks.Create.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Hooks.Create.route) }
            Self.record("NetlifyContracts2.Hooks.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Hooks.Get.route) }
            Self.record("NetlifyContracts2.Hooks.Update.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Hooks.Update.route) }
            Self.record("NetlifyContracts2.Hooks.Delete.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Hooks.Delete.route) }
            Self.record("NetlifyContracts2.Hooks.Enable.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Hooks.Enable.route) }
            Self.record("NetlifyContracts2.Oauth.Tickets.Create.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Oauth.Tickets.Create.route) }
            Self.record("NetlifyContracts2.Oauth.Tickets.Get.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Oauth.Tickets.Get.route) }
            Self.record("NetlifyContracts2.Oauth.Tickets.Exchange.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Oauth.Tickets.Exchange.route) }
            Self.record("NetlifyContracts2.DeployKeys.List.route", expected: 2) { Benchmark.consume(NetlifyContracts2.DeployKeys.List.route) }
            Self.record("NetlifyContracts2.DeployKeys.Create.route", expected: 2) { Benchmark.consume(NetlifyContracts2.DeployKeys.Create.route) }
            Self.record("NetlifyContracts2.DeployKeys.Get.route", expected: 2) { Benchmark.consume(NetlifyContracts2.DeployKeys.Get.route) }
            Self.record("NetlifyContracts2.DeployKeys.Delete.route", expected: 2) { Benchmark.consume(NetlifyContracts2.DeployKeys.Delete.route) }
            Self.record("NetlifyContracts2.Members.List.route", expected: 4) { Benchmark.consume(NetlifyContracts2.Members.List.route) }
            Self.record("NetlifyContracts2.Members.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Members.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("NetlifyContracts2.Members.Get.route", expected: 4) { Benchmark.consume(NetlifyContracts2.Members.Get.route) }
            Self.record("NetlifyContracts2.Members.Update.route", expected: 4) { Benchmark.consume(NetlifyContracts2.Members.Update.route) }
            Self.record("NetlifyContracts2.Members.Delete.route", expected: 4) { Benchmark.consume(NetlifyContracts2.Members.Delete.route) }
            Self.record("NetlifyContracts2.Billing.PaymentMethods.List.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Billing.PaymentMethods.List.route) }
            Self.record("NetlifyContracts2.AgentRunners.UploadUrl.Create.route", expected: 2) { Benchmark.consume(NetlifyContracts2.AgentRunners.UploadUrl.Create.route) }
            Self.record("NetlifyContracts2.AgentRunners.Diff.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts2.AgentRunners.Diff.Get.route) }
            Self.record("NetlifyContracts2.AgentRunners.Sessions.List.route", expected: 3) { Benchmark.consume(NetlifyContracts2.AgentRunners.Sessions.List.route) }
            Self.record("NetlifyContracts2.AgentRunners.Sessions.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts2.AgentRunners.Sessions.Create.route) }
            Self.record("NetlifyContracts2.AgentRunners.Sessions.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts2.AgentRunners.Sessions.Get.route) }
            Self.record("NetlifyContracts2.AgentRunners.Sessions.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts2.AgentRunners.Sessions.Update.route) }
            Self.record("NetlifyContracts2.AgentRunners.Sessions.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts2.AgentRunners.Sessions.Delete.route) }
            Self.record("NetlifyContracts2.AgentRunners.Sessions.Stop.route", expected: 4) { Benchmark.consume(NetlifyContracts2.AgentRunners.Sessions.Stop.route) }
            Self.record("NetlifyContracts2.AgentRunners.Sessions.Answer.route", expected: 4) { Benchmark.consume(NetlifyContracts2.AgentRunners.Sessions.Answer.route) }
            Self.record("NetlifyContracts2.AgentRunners.List.route", expected: 2) { Benchmark.consume(NetlifyContracts2.AgentRunners.List.route) }
            Self.record("NetlifyContracts2.AgentRunners.Create.route", expected: 2) { Benchmark.consume(NetlifyContracts2.AgentRunners.Create.route) }
            Self.record("NetlifyContracts2.AgentRunners.Get.route", expected: 2) { Benchmark.consume(NetlifyContracts2.AgentRunners.Get.route) }
            Self.record("NetlifyContracts2.AgentRunners.Update.route", expected: 2) { Benchmark.consume(NetlifyContracts2.AgentRunners.Update.route) }
            Self.record("NetlifyContracts2.AgentRunners.Delete.route", expected: 2) { Benchmark.consume(NetlifyContracts2.AgentRunners.Delete.route) }
            Self.record("NetlifyContracts2.AgentRunners.Stop.route", expected: 3) { Benchmark.consume(NetlifyContracts2.AgentRunners.Stop.route) }
            Self.record("NetlifyContracts2.AgentRunners.Archive.route", expected: 3) { Benchmark.consume(NetlifyContracts2.AgentRunners.Archive.route) }
            Self.record("NetlifyContracts2.AgentRunners.PullRequest.route", expected: 3) { Benchmark.consume(NetlifyContracts2.AgentRunners.PullRequest.route) }
            Self.record("NetlifyContracts2.AgentRunners.Commit.route", expected: 3) { Benchmark.consume(NetlifyContracts2.AgentRunners.Commit.route) }
            Self.record("NetlifyContracts2.Submissions.List.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Submissions.List.route) }
            Self.record("NetlifyContracts2.Submissions.Delete.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Submissions.Delete.route) }
            Self.record("NetlifyContracts2.Services.Manifest.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts2.Services.Manifest.Get.route) }
            Self.record("NetlifyContracts2.Services.List.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Services.List.route) }
            Self.record("NetlifyContracts2.Services.Get.route", expected: 2) { Benchmark.consume(NetlifyContracts2.Services.Get.route) }
            Self.record("NetlifyContracts2.User.Get.route", expected: 2) { Benchmark.consume(NetlifyContracts2.User.Get.route) }
            Self.record("NetlifyContracts2.DnsZones.Transfer.Run.route", expected: 3) { Benchmark.consume(NetlifyContracts2.DnsZones.Transfer.Run.route) }
            Self.record("NetlifyContracts2.DnsZones.DnsRecords.List.route", expected: 3) { Benchmark.consume(NetlifyContracts2.DnsZones.DnsRecords.List.route) }
            Self.record("NetlifyContracts2.DnsZones.DnsRecords.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts2.DnsZones.DnsRecords.Create.route) }
            Self.record("NetlifyContracts2.DnsZones.DnsRecords.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts2.DnsZones.DnsRecords.Get.route) }
            Self.record("NetlifyContracts2.DnsZones.DnsRecords.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts2.DnsZones.DnsRecords.Delete.route) }
            Self.record("NetlifyContracts2.DnsZones.List.route", expected: 2) { Benchmark.consume(NetlifyContracts2.DnsZones.List.route) }
            Self.record("NetlifyContracts2.DnsZones.Create.route", expected: 2) { Benchmark.consume(NetlifyContracts2.DnsZones.Create.route) }
            Self.record("NetlifyContracts2.DnsZones.Get.route", expected: 2) { Benchmark.consume(NetlifyContracts2.DnsZones.Get.route) }
            Self.record("NetlifyContracts2.DnsZones.Delete.route", expected: 2) { Benchmark.consume(NetlifyContracts2.DnsZones.Delete.route) }
            Self.record("NetlifyContracts2.AiGateway.Providers.Get.route", expected: 2) { Benchmark.consume(NetlifyContracts2.AiGateway.Providers.Get.route) }
        }
    }
#endif
