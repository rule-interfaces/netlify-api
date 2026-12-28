#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Netlify_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("NetlifyContracts1.Sites.Ssl.Certificates.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Ssl.Certificates.List.route) }
            Self.record("NetlifyContracts1.Sites.Ssl.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Ssl.Get.route) }
            Self.record("NetlifyContracts1.Sites.Ssl.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Ssl.Create.route) }
            Self.record("NetlifyContracts1.Sites.Functions.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Functions.List.route) }
            Self.record("NetlifyContracts1.Sites.Forms.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Forms.List.route) }
            Self.record("NetlifyContracts1.Sites.Forms.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Forms.Delete.route) }
            Self.record("NetlifyContracts1.Sites.Submissions.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Submissions.List.route) }
            Self.record("NetlifyContracts1.Sites.Files.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Files.List.route) }
            Self.record("NetlifyContracts1.Sites.Files.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Files.Get.route) }
            Self.record("NetlifyContracts1.Sites.Assets.PublicSignature.Get.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.Assets.PublicSignature.Get.route) }
            Self.record("NetlifyContracts1.Sites.Assets.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Assets.List.route) }
            Self.record("NetlifyContracts1.Sites.Assets.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Assets.Create.route) }
            Self.record("NetlifyContracts1.Sites.Assets.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Assets.Get.route) }
            Self.record("NetlifyContracts1.Sites.Assets.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Assets.Update.route) }
            Self.record("NetlifyContracts1.Sites.Assets.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Assets.Delete.route) }
            Self.record("NetlifyContracts1.Sites.Snippets.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Snippets.List.route) }
            Self.record("NetlifyContracts1.Sites.Snippets.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Snippets.Create.route) }
            Self.record("NetlifyContracts1.Sites.Snippets.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Snippets.Get.route) }
            Self.record("NetlifyContracts1.Sites.Snippets.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Snippets.Update.route) }
            Self.record("NetlifyContracts1.Sites.Snippets.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Snippets.Delete.route) }
            Self.record("NetlifyContracts1.Sites.Metadata.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Metadata.Get.route) }
            Self.record("NetlifyContracts1.Sites.Metadata.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Metadata.Update.route) }
            Self.record("NetlifyContracts1.Sites.BuildHooks.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.BuildHooks.List.route) }
            Self.record("NetlifyContracts1.Sites.BuildHooks.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.BuildHooks.Create.route) }
            Self.record("NetlifyContracts1.Sites.BuildHooks.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.BuildHooks.Get.route) }
            Self.record("NetlifyContracts1.Sites.BuildHooks.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.BuildHooks.Update.route) }
            Self.record("NetlifyContracts1.Sites.BuildHooks.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.BuildHooks.Delete.route) }
            Self.record("NetlifyContracts1.Sites.Deploys.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Deploys.List.route) }
            Self.record("NetlifyContracts1.Sites.Deploys.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Deploys.Create.route) }
            Self.record("NetlifyContracts1.Sites.Deploys.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Deploys.Get.route) }
            Self.record("NetlifyContracts1.Sites.Deploys.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Deploys.Update.route) }
            Self.record("NetlifyContracts1.Sites.Deploys.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Deploys.Delete.route) }
            Self.record("NetlifyContracts1.Sites.Deploys.Restore.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.Deploys.Restore.route) }
            Self.record("NetlifyContracts1.Sites.Deploys.CreateZip.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Deploys.CreateZip.route) }
            Self.record("NetlifyContracts1.Sites.Builds.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Builds.List.route) }
            Self.record("NetlifyContracts1.Sites.Builds.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Builds.Create.route) }
            Self.record("NetlifyContracts1.Sites.DeployedBranches.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.DeployedBranches.List.route) }
            Self.record("NetlifyContracts1.Sites.UnlinkRepo.Run.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.UnlinkRepo.Run.route) }
            Self.record("NetlifyContracts1.Sites.Enable.Run.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Enable.Run.route) }
            Self.record("NetlifyContracts1.Sites.Disable.Run.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Disable.Run.route) }
            Self.record("NetlifyContracts1.Sites.Dns.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Dns.List.route) }
            Self.record("NetlifyContracts1.Sites.Dns.Configure.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Dns.Configure.route) }
            Self.record("NetlifyContracts1.Sites.Rollback.Run.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Rollback.Run.route) }
            Self.record("NetlifyContracts1.Sites.Plugins.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Plugins.Update.route) }
            Self.record("NetlifyContracts1.Sites.PluginRuns.Latest.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.PluginRuns.Latest.List.route) }
            Self.record("NetlifyContracts1.Sites.ServiceInstances.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.ServiceInstances.List.route) }
            Self.record("NetlifyContracts1.Sites.Services.Instances.Create.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.Services.Instances.Create.route) }
            Self.record("NetlifyContracts1.Sites.Services.Instances.Get.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.Services.Instances.Get.route) }
            Self.record("NetlifyContracts1.Sites.Services.Instances.Update.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.Services.Instances.Update.route) }
            Self.record("NetlifyContracts1.Sites.Services.Instances.Delete.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.Services.Instances.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("NetlifyContracts1.Sites.Identity.Users.Lookup.Create.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.Identity.Users.Lookup.Create.route) }
            Self.record("NetlifyContracts1.Sites.Identity.Users.Get.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.Identity.Users.Get.route) }
            Self.record("NetlifyContracts1.Sites.TrafficSplits.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.TrafficSplits.List.route) }
            Self.record("NetlifyContracts1.Sites.TrafficSplits.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.TrafficSplits.Create.route) }
            Self.record("NetlifyContracts1.Sites.TrafficSplits.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.TrafficSplits.Get.route) }
            Self.record("NetlifyContracts1.Sites.TrafficSplits.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.TrafficSplits.Update.route) }
            Self.record("NetlifyContracts1.Sites.TrafficSplits.Publish.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.TrafficSplits.Publish.route) }
            Self.record("NetlifyContracts1.Sites.TrafficSplits.Unpublish.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.TrafficSplits.Unpublish.route) }
            Self.record("NetlifyContracts1.Sites.DevServers.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.DevServers.List.route) }
            Self.record("NetlifyContracts1.Sites.DevServers.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.DevServers.Create.route) }
            Self.record("NetlifyContracts1.Sites.DevServers.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.DevServers.Delete.route) }
            Self.record("NetlifyContracts1.Sites.DevServers.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.DevServers.Get.route) }
            Self.record("NetlifyContracts1.Sites.DevServers.Activity.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.DevServers.Activity.route) }
            Self.record("NetlifyContracts1.Sites.DevServers.State.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.DevServers.State.route) }
            Self.record("NetlifyContracts1.Sites.DevServerHooks.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.DevServerHooks.List.route) }
            Self.record("NetlifyContracts1.Sites.DevServerHooks.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.DevServerHooks.Create.route) }
            Self.record("NetlifyContracts1.Sites.DevServerHooks.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.DevServerHooks.Get.route) }
            Self.record("NetlifyContracts1.Sites.DevServerHooks.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.DevServerHooks.Update.route) }
            Self.record("NetlifyContracts1.Sites.DevServerHooks.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.DevServerHooks.Delete.route) }
            Self.record("NetlifyContracts1.Sites.AgentRunnerHooks.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.AgentRunnerHooks.List.route) }
            Self.record("NetlifyContracts1.Sites.AgentRunnerHooks.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.AgentRunnerHooks.Create.route) }
            Self.record("NetlifyContracts1.Sites.AgentRunnerHooks.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.AgentRunnerHooks.Get.route) }
            Self.record("NetlifyContracts1.Sites.AgentRunnerHooks.Update.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.AgentRunnerHooks.Update.route) }
            Self.record("NetlifyContracts1.Sites.AgentRunnerHooks.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.AgentRunnerHooks.Delete.route) }
            Self.record("NetlifyContracts1.Sites.AiGateway.Token.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.AiGateway.Token.Get.route) }
            Self.record("NetlifyContracts1.Sites.Database.Branch.Compute.Settings.Replace.route", expected: 4) {
                Benchmark.consume(NetlifyContracts1.Sites.Database.Branch.Compute.Settings.Replace.route)
            }
            Self.record("NetlifyContracts1.Sites.Database.Branch.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Branch.Create.route) }
            Self.record("NetlifyContracts1.Sites.Database.Branch.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Branch.Get.route) }
            Self.record("NetlifyContracts1.Sites.Database.Branch.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Branch.Delete.route) }
            Self.record("NetlifyContracts1.Sites.Database.Branch.Reset.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.Database.Branch.Reset.route) }
            Self.record("NetlifyContracts1.Sites.Database.Branches.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Branches.Get.route) }
            Self.record("NetlifyContracts1.Sites.Database.Compute.Settings.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Compute.Settings.Get.route) }
            Self.record("NetlifyContracts1.Sites.Database.Compute.Settings.Replace.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Compute.Settings.Replace.route) }
            Self.record("NetlifyContracts1.Sites.Database.Compute.Settings.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Compute.Settings.Delete.route) }
            Self.record("NetlifyContracts1.Sites.Database.Migrations.GetSiteIdQuery.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Migrations.GetSiteIdQuery.route) }
            Self.record("NetlifyContracts1.Sites.Database.Migrations.GetSiteIdName.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Migrations.GetSiteIdName.route) }
            Self.record("NetlifyContracts1.Sites.Database.Migrations.Run.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Migrations.Run.route) }
            Self.record("NetlifyContracts1.Sites.Database.Snapshot.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Snapshot.Create.route) }
            Self.record("NetlifyContracts1.Sites.Database.Snapshot.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Snapshot.Delete.route) }
            Self.record("NetlifyContracts1.Sites.Database.Snapshot.Restore.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.Database.Snapshot.Restore.route) }
            Self.record("NetlifyContracts1.Sites.Database.Snapshots.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Snapshots.Get.route) }
            Self.record("NetlifyContracts1.Sites.Database.Get.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Get.route) }
            Self.record("NetlifyContracts1.Sites.Database.Create.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Create.route) }
            Self.record("NetlifyContracts1.Sites.Database.Delete.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Database.Delete.route) }
            Self.record("NetlifyContracts1.Sites.Env.List.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.Env.List.route) }
            Self.record("NetlifyContracts1.Sites.ListQuery.route", expected: 2) { Benchmark.consume(NetlifyContracts1.Sites.ListQuery.route) }
            Self.record("NetlifyContracts1.Sites.Create.route", expected: 2) { Benchmark.consume(NetlifyContracts1.Sites.Create.route) }
            Self.record("NetlifyContracts1.Sites.Get.route", expected: 2) { Benchmark.consume(NetlifyContracts1.Sites.Get.route) }
            Self.record("NetlifyContracts1.Sites.Update.route", expected: 2) { Benchmark.consume(NetlifyContracts1.Sites.Update.route) }
            Self.record("NetlifyContracts1.Sites.Delete.route", expected: 2) { Benchmark.consume(NetlifyContracts1.Sites.Delete.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("NetlifyContracts1.Sites.ListAccountSlug.route", expected: 4) { Benchmark.consume(NetlifyContracts1.Sites.ListAccountSlug.route) }
            Self.record("NetlifyContracts1.Sites.CreateInTeam.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.CreateInTeam.route) }
            Self.record("NetlifyContracts1.Sites.CreateAgentRunner.route", expected: 3) { Benchmark.consume(NetlifyContracts1.Sites.CreateAgentRunner.route) }
        }
    }
#endif
