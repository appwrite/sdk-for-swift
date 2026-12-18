import Foundation
import JSONCodable

/// Function
open class Function: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case updatedAt = "$updatedAt"
        case execute = "execute"
        case name = "name"
        case description = "description"
        case enabled = "enabled"
        case live = "live"
        case logging = "logging"
        case runtime = "runtime"
        case deploymentRetention = "deploymentRetention"
        case deploymentId = "deploymentId"
        case deploymentCreatedAt = "deploymentCreatedAt"
        case latestDeploymentId = "latestDeploymentId"
        case latestDeploymentCreatedAt = "latestDeploymentCreatedAt"
        case latestDeploymentStatus = "latestDeploymentStatus"
        case scopes = "scopes"
        case vars = "vars"
        case events = "events"
        case schedule = "schedule"
        case interval = "interval"
        case timeout = "timeout"
        case entrypoint = "entrypoint"
        case commands = "commands"
        case framework = "framework"
        case version = "version"
        case installationId = "installationId"
        case providerRepositoryId = "providerRepositoryId"
        case providerBranch = "providerBranch"
        case providerRootDirectory = "providerRootDirectory"
        case providerSilentMode = "providerSilentMode"
        case providerComments = "providerComments"
        case providerDeployments = "providerDeployments"
        case providerStatuses = "providerStatuses"
        case providerBranches = "providerBranches"
        case providerPaths = "providerPaths"
        case buildSpecification = "buildSpecification"
        case runtimeSpecification = "runtimeSpecification"
        case emailEnabled = "emailEnabled"
    }

    /// Function ID.
    public let id: String
    /// Function creation date in ISO 8601 format.
    public let createdAt: String
    /// Function update date in ISO 8601 format.
    public let updatedAt: String
    /// Execution permissions.
    public let execute: [String]
    /// Function name.
    public let name: String
    /// Optional description for the function.
    public let description: String
    /// Function enabled.
    public let enabled: Bool
    /// Is the function deployed with the latest configuration? This is set to false if you&#039;ve changed an environment variables, entrypoint, commands, or other settings that needs redeploy to be applied. When the value is false, redeploy the function to update it with the latest configuration.
    public let live: Bool
    /// When disabled, executions will exclude logs and errors, and will be slightly faster.
    public let logging: Bool
    /// Function execution and build runtime.
    public let runtime: String
    /// How many days to keep the non-active deployments before they will be automatically deleted.
    public let deploymentRetention: Int
    /// Function&#039;s active deployment ID.
    public let deploymentId: String
    /// Active deployment creation date in ISO 8601 format.
    public let deploymentCreatedAt: String
    /// Function&#039;s latest deployment ID.
    public let latestDeploymentId: String
    /// Latest deployment creation date in ISO 8601 format.
    public let latestDeploymentCreatedAt: String
    /// Status of latest deployment. Possible values are &quot;waiting&quot;, &quot;processing&quot;, &quot;building&quot;, &quot;ready&quot;, and &quot;failed&quot;.
    public let latestDeploymentStatus: String
    /// Allowed permission scopes.
    public let scopes: [String]
    /// Function variables.
    public let vars: [Variable]
    /// Function trigger events.
    public let events: [String]
    /// Function execution schedule in CRON format.
    public let schedule: String
    /// Minutes between scheduled executions. 0 when the function has no interval.
    public let interval: Int?
    /// Function execution timeout in seconds.
    public let timeout: Int
    /// The entrypoint file used to execute the deployment.
    public let entrypoint: String
    /// The build command used to build the deployment.
    public let commands: String
    /// Web framework the function runs, such as `express`. Empty for a function written for the Appwrite runtime.
    public let framework: String
    /// Version of Open Runtimes used for the function.
    public let version: String
    /// Function VCS (Version Control System) installation id.
    public let installationId: String
    /// VCS (Version Control System) Repository ID
    public let providerRepositoryId: String
    /// VCS (Version Control System) branch name
    public let providerBranch: String
    /// Path to function in VCS (Version Control System) repository
    public let providerRootDirectory: String
    /// Is VCS (Version Control System) connection is in silent mode? When in silence mode, no comments will be posted on the repository pull or merge requests
    public let providerSilentMode: Bool
    /// Whether a build summary is posted on pull requests. Commit statuses are still reported when disabled.
    public let providerComments: Bool
    /// Whether pushes that match the branch and path rules are deployed automatically.
    public let providerDeployments: Bool
    /// Whether the build status is reported on each commit.
    public let providerStatuses: Bool
    /// List of branch name patterns that trigger automatic deployments. Supports glob wildcards. Empty list deploys on all branches.
    public let providerBranches: [String]
    /// List of file path patterns that trigger automatic deployments. Supports glob wildcards. Empty list deploys on all file changes.
    public let providerPaths: [String]
    /// Machine specification for deployment builds.
    public let buildSpecification: String
    /// Machine specification for executions.
    public let runtimeSpecification: String
    /// Whether inbound email (SMTP) may trigger this function. Opt-in; default is false. When disabled, recipients for this function are rejected.
    public let emailEnabled: Bool

    init(
        id: String,
        createdAt: String,
        updatedAt: String,
        execute: [String],
        name: String,
        description: String,
        enabled: Bool,
        live: Bool,
        logging: Bool,
        runtime: String,
        deploymentRetention: Int,
        deploymentId: String,
        deploymentCreatedAt: String,
        latestDeploymentId: String,
        latestDeploymentCreatedAt: String,
        latestDeploymentStatus: String,
        scopes: [String],
        vars: [Variable],
        events: [String],
        schedule: String,
        interval: Int?,
        timeout: Int,
        entrypoint: String,
        commands: String,
        framework: String,
        version: String,
        installationId: String,
        providerRepositoryId: String,
        providerBranch: String,
        providerRootDirectory: String,
        providerSilentMode: Bool,
        providerComments: Bool,
        providerDeployments: Bool,
        providerStatuses: Bool,
        providerBranches: [String],
        providerPaths: [String],
        buildSpecification: String,
        runtimeSpecification: String,
        emailEnabled: Bool
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.execute = execute
        self.name = name
        self.description = description
        self.enabled = enabled
        self.live = live
        self.logging = logging
        self.runtime = runtime
        self.deploymentRetention = deploymentRetention
        self.deploymentId = deploymentId
        self.deploymentCreatedAt = deploymentCreatedAt
        self.latestDeploymentId = latestDeploymentId
        self.latestDeploymentCreatedAt = latestDeploymentCreatedAt
        self.latestDeploymentStatus = latestDeploymentStatus
        self.scopes = scopes
        self.vars = vars
        self.events = events
        self.schedule = schedule
        self.interval = interval
        self.timeout = timeout
        self.entrypoint = entrypoint
        self.commands = commands
        self.framework = framework
        self.version = version
        self.installationId = installationId
        self.providerRepositoryId = providerRepositoryId
        self.providerBranch = providerBranch
        self.providerRootDirectory = providerRootDirectory
        self.providerSilentMode = providerSilentMode
        self.providerComments = providerComments
        self.providerDeployments = providerDeployments
        self.providerStatuses = providerStatuses
        self.providerBranches = providerBranches
        self.providerPaths = providerPaths
        self.buildSpecification = buildSpecification
        self.runtimeSpecification = runtimeSpecification
        self.emailEnabled = emailEnabled
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.updatedAt = try container.contains(.updatedAt) ? container.decode(String.self, forKey: .updatedAt) : ""
        self.execute = try container.contains(.execute) ? container.decode([String].self, forKey: .execute) : []
        self.name = try container.contains(.name) ? container.decode(String.self, forKey: .name) : ""
        self.description = try container.contains(.description) ? container.decode(String.self, forKey: .description) : ""
        self.enabled = try container.contains(.enabled) ? container.decode(Bool.self, forKey: .enabled) : true
        self.live = try container.contains(.live) ? container.decode(Bool.self, forKey: .live) : true
        self.logging = try container.contains(.logging) ? container.decode(Bool.self, forKey: .logging) : true
        self.runtime = try container.contains(.runtime) ? container.decode(String.self, forKey: .runtime) : ""
        self.deploymentRetention = try container.contains(.deploymentRetention) ? container.decode(Int.self, forKey: .deploymentRetention) : 0
        self.deploymentId = try container.contains(.deploymentId) ? container.decode(String.self, forKey: .deploymentId) : ""
        self.deploymentCreatedAt = try container.contains(.deploymentCreatedAt) ? container.decode(String.self, forKey: .deploymentCreatedAt) : ""
        self.latestDeploymentId = try container.contains(.latestDeploymentId) ? container.decode(String.self, forKey: .latestDeploymentId) : ""
        self.latestDeploymentCreatedAt = try container.contains(.latestDeploymentCreatedAt) ? container.decode(String.self, forKey: .latestDeploymentCreatedAt) : ""
        self.latestDeploymentStatus = try container.contains(.latestDeploymentStatus) ? container.decode(String.self, forKey: .latestDeploymentStatus) : ""
        self.scopes = try container.contains(.scopes) ? container.decode([String].self, forKey: .scopes) : []
        self.vars = try container.contains(.vars) ? container.decode([Variable].self, forKey: .vars) : []
        self.events = try container.contains(.events) ? container.decode([String].self, forKey: .events) : []
        self.schedule = try container.contains(.schedule) ? container.decode(String.self, forKey: .schedule) : ""
        self.interval = try container.decodeIfPresent(Int.self, forKey: .interval)
        self.timeout = try container.contains(.timeout) ? container.decode(Int.self, forKey: .timeout) : 15
        self.entrypoint = try container.contains(.entrypoint) ? container.decode(String.self, forKey: .entrypoint) : ""
        self.commands = try container.contains(.commands) ? container.decode(String.self, forKey: .commands) : ""
        self.framework = try container.contains(.framework) ? container.decode(String.self, forKey: .framework) : ""
        self.version = try container.contains(.version) ? container.decode(String.self, forKey: .version) : "v5"
        self.installationId = try container.contains(.installationId) ? container.decode(String.self, forKey: .installationId) : ""
        self.providerRepositoryId = try container.contains(.providerRepositoryId) ? container.decode(String.self, forKey: .providerRepositoryId) : ""
        self.providerBranch = try container.contains(.providerBranch) ? container.decode(String.self, forKey: .providerBranch) : ""
        self.providerRootDirectory = try container.contains(.providerRootDirectory) ? container.decode(String.self, forKey: .providerRootDirectory) : ""
        self.providerSilentMode = try container.contains(.providerSilentMode) ? container.decode(Bool.self, forKey: .providerSilentMode) : false
        self.providerComments = try container.contains(.providerComments) ? container.decode(Bool.self, forKey: .providerComments) : true
        self.providerDeployments = try container.contains(.providerDeployments) ? container.decode(Bool.self, forKey: .providerDeployments) : true
        self.providerStatuses = try container.contains(.providerStatuses) ? container.decode(Bool.self, forKey: .providerStatuses) : true
        self.providerBranches = try container.contains(.providerBranches) ? container.decode([String].self, forKey: .providerBranches) : []
        self.providerPaths = try container.contains(.providerPaths) ? container.decode([String].self, forKey: .providerPaths) : []
        self.buildSpecification = try container.contains(.buildSpecification) ? container.decode(String.self, forKey: .buildSpecification) : "s-1vcpu-512mb"
        self.runtimeSpecification = try container.contains(.runtimeSpecification) ? container.decode(String.self, forKey: .runtimeSpecification) : "s-1vcpu-512mb"
        self.emailEnabled = try container.contains(.emailEnabled) ? container.decode(Bool.self, forKey: .emailEnabled) : false
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
        try container.encode(execute, forKey: .execute)
        try container.encode(name, forKey: .name)
        try container.encode(description, forKey: .description)
        try container.encode(enabled, forKey: .enabled)
        try container.encode(live, forKey: .live)
        try container.encode(logging, forKey: .logging)
        try container.encode(runtime, forKey: .runtime)
        try container.encode(deploymentRetention, forKey: .deploymentRetention)
        try container.encode(deploymentId, forKey: .deploymentId)
        try container.encode(deploymentCreatedAt, forKey: .deploymentCreatedAt)
        try container.encode(latestDeploymentId, forKey: .latestDeploymentId)
        try container.encode(latestDeploymentCreatedAt, forKey: .latestDeploymentCreatedAt)
        try container.encode(latestDeploymentStatus, forKey: .latestDeploymentStatus)
        try container.encode(scopes, forKey: .scopes)
        try container.encode(vars, forKey: .vars)
        try container.encode(events, forKey: .events)
        try container.encode(schedule, forKey: .schedule)
        try container.encodeIfPresent(interval, forKey: .interval)
        try container.encode(timeout, forKey: .timeout)
        try container.encode(entrypoint, forKey: .entrypoint)
        try container.encode(commands, forKey: .commands)
        try container.encode(framework, forKey: .framework)
        try container.encode(version, forKey: .version)
        try container.encode(installationId, forKey: .installationId)
        try container.encode(providerRepositoryId, forKey: .providerRepositoryId)
        try container.encode(providerBranch, forKey: .providerBranch)
        try container.encode(providerRootDirectory, forKey: .providerRootDirectory)
        try container.encode(providerSilentMode, forKey: .providerSilentMode)
        try container.encode(providerComments, forKey: .providerComments)
        try container.encode(providerDeployments, forKey: .providerDeployments)
        try container.encode(providerStatuses, forKey: .providerStatuses)
        try container.encode(providerBranches, forKey: .providerBranches)
        try container.encode(providerPaths, forKey: .providerPaths)
        try container.encode(buildSpecification, forKey: .buildSpecification)
        try container.encode(runtimeSpecification, forKey: .runtimeSpecification)
        try container.encode(emailEnabled, forKey: .emailEnabled)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "$updatedAt": updatedAt as Any,
            "execute": execute as Any,
            "name": name as Any,
            "description": description as Any,
            "enabled": enabled as Any,
            "live": live as Any,
            "logging": logging as Any,
            "runtime": runtime as Any,
            "deploymentRetention": deploymentRetention as Any,
            "deploymentId": deploymentId as Any,
            "deploymentCreatedAt": deploymentCreatedAt as Any,
            "latestDeploymentId": latestDeploymentId as Any,
            "latestDeploymentCreatedAt": latestDeploymentCreatedAt as Any,
            "latestDeploymentStatus": latestDeploymentStatus as Any,
            "scopes": scopes as Any,
            "vars": vars.map { $0.toMap() } as Any,
            "events": events as Any,
            "schedule": schedule as Any,
            "interval": interval as Any,
            "timeout": timeout as Any,
            "entrypoint": entrypoint as Any,
            "commands": commands as Any,
            "framework": framework as Any,
            "version": version as Any,
            "installationId": installationId as Any,
            "providerRepositoryId": providerRepositoryId as Any,
            "providerBranch": providerBranch as Any,
            "providerRootDirectory": providerRootDirectory as Any,
            "providerSilentMode": providerSilentMode as Any,
            "providerComments": providerComments as Any,
            "providerDeployments": providerDeployments as Any,
            "providerStatuses": providerStatuses as Any,
            "providerBranches": providerBranches as Any,
            "providerPaths": providerPaths as Any,
            "buildSpecification": buildSpecification as Any,
            "runtimeSpecification": runtimeSpecification as Any,
            "emailEnabled": emailEnabled as Any,
        ]
    }

    public static func from(map: [String: Any]) -> Function {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "$updatedAt": "",
            "execute": [Any](),
            "name": "",
            "description": "",
            "enabled": true,
            "live": true,
            "logging": true,
            "runtime": "",
            "deploymentRetention": 0,
            "deploymentId": "",
            "deploymentCreatedAt": "",
            "latestDeploymentId": "",
            "latestDeploymentCreatedAt": "",
            "latestDeploymentStatus": "",
            "scopes": [Any](),
            "vars": [Any](),
            "events": [Any](),
            "schedule": "",
            "timeout": 15,
            "entrypoint": "",
            "commands": "",
            "framework": "",
            "version": "v5",
            "installationId": "",
            "providerRepositoryId": "",
            "providerBranch": "",
            "providerRootDirectory": "",
            "providerSilentMode": false,
            "providerComments": true,
            "providerDeployments": true,
            "providerStatuses": true,
            "providerBranches": [Any](),
            "providerPaths": [Any](),
            "buildSpecification": "s-1vcpu-512mb",
            "runtimeSpecification": "s-1vcpu-512mb",
            "emailEnabled": false,
        ]
        let map = defaults.merging(map) { _, new in new }

        return Function(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            updatedAt: map["$updatedAt"] as! String,
            execute: map["execute"] as! [String],
            name: map["name"] as! String,
            description: map["description"] as! String,
            enabled: map["enabled"] as! Bool,
            live: map["live"] as! Bool,
            logging: map["logging"] as! Bool,
            runtime: map["runtime"] as! String,
            deploymentRetention: map["deploymentRetention"] as! Int,
            deploymentId: map["deploymentId"] as! String,
            deploymentCreatedAt: map["deploymentCreatedAt"] as! String,
            latestDeploymentId: map["latestDeploymentId"] as! String,
            latestDeploymentCreatedAt: map["latestDeploymentCreatedAt"] as! String,
            latestDeploymentStatus: map["latestDeploymentStatus"] as! String,
            scopes: map["scopes"] as! [String],
            vars: (map["vars"] as! [[String: Any]]).map { Variable.from(map: $0) },
            events: map["events"] as! [String],
            schedule: map["schedule"] as! String,
            interval: map["interval"] as? Int,
            timeout: map["timeout"] as! Int,
            entrypoint: map["entrypoint"] as! String,
            commands: map["commands"] as! String,
            framework: map["framework"] as! String,
            version: map["version"] as! String,
            installationId: map["installationId"] as! String,
            providerRepositoryId: map["providerRepositoryId"] as! String,
            providerBranch: map["providerBranch"] as! String,
            providerRootDirectory: map["providerRootDirectory"] as! String,
            providerSilentMode: map["providerSilentMode"] as! Bool,
            providerComments: map["providerComments"] as! Bool,
            providerDeployments: map["providerDeployments"] as! Bool,
            providerStatuses: map["providerStatuses"] as! Bool,
            providerBranches: map["providerBranches"] as! [String],
            providerPaths: map["providerPaths"] as! [String],
            buildSpecification: map["buildSpecification"] as! String,
            runtimeSpecification: map["runtimeSpecification"] as! String,
            emailEnabled: map["emailEnabled"] as! Bool
        )
    }
}
