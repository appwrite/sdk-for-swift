import Foundation
import JSONCodable

/// Site
open class Site: Codable {

    enum CodingKeys: String, CodingKey {
        case id = "$id"
        case createdAt = "$createdAt"
        case updatedAt = "$updatedAt"
        case name = "name"
        case description = "description"
        case enabled = "enabled"
        case live = "live"
        case logging = "logging"
        case framework = "framework"
        case deploymentRetention = "deploymentRetention"
        case deploymentId = "deploymentId"
        case deploymentCreatedAt = "deploymentCreatedAt"
        case deploymentScreenshotLight = "deploymentScreenshotLight"
        case deploymentScreenshotDark = "deploymentScreenshotDark"
        case latestDeploymentId = "latestDeploymentId"
        case latestDeploymentCreatedAt = "latestDeploymentCreatedAt"
        case latestDeploymentStatus = "latestDeploymentStatus"
        case scopes = "scopes"
        case vars = "vars"
        case timeout = "timeout"
        case installCommand = "installCommand"
        case buildCommand = "buildCommand"
        case startCommand = "startCommand"
        case outputDirectory = "outputDirectory"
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
        case buildRuntime = "buildRuntime"
        case adapter = "adapter"
        case fallbackFile = "fallbackFile"
        case analyticsEnabled = "analyticsEnabled"
        case analyticsPropertyId = "analyticsPropertyId"
    }

    /// Site ID.
    public let id: String
    /// Site creation date in ISO 8601 format.
    public let createdAt: String
    /// Site update date in ISO 8601 format.
    public let updatedAt: String
    /// Site name.
    public let name: String
    /// Optional description for the site.
    public let description: String
    /// Site enabled.
    public let enabled: Bool
    /// Is the site deployed with the latest configuration? This is set to false if you&#039;ve changed an environment variables, entrypoint, commands, or other settings that needs redeploy to be applied. When the value is false, redeploy the site to update it with the latest configuration.
    public let live: Bool
    /// When disabled, request logs will exclude logs and errors, and site responses will be slightly faster.
    public let logging: Bool
    /// Site framework.
    public let framework: String
    /// How many days to keep the non-active deployments before they will be automatically deleted.
    public let deploymentRetention: Int
    /// Site&#039;s active deployment ID.
    public let deploymentId: String
    /// Active deployment creation date in ISO 8601 format.
    public let deploymentCreatedAt: String
    /// Screenshot of active deployment with light theme preference file ID.
    public let deploymentScreenshotLight: String
    /// Screenshot of active deployment with dark theme preference file ID.
    public let deploymentScreenshotDark: String
    /// Site&#039;s latest deployment ID.
    public let latestDeploymentId: String
    /// Latest deployment creation date in ISO 8601 format.
    public let latestDeploymentCreatedAt: String
    /// Status of latest deployment. Possible values are &quot;waiting&quot;, &quot;processing&quot;, &quot;building&quot;, &quot;ready&quot;, and &quot;failed&quot;.
    public let latestDeploymentStatus: String
    /// Allowed permission scopes.
    public let scopes: [String]
    /// Site variables.
    public let vars: [Variable]
    /// Site request timeout in seconds.
    public let timeout: Int
    /// The install command used to install the site dependencies.
    public let installCommand: String
    /// The build command used to build the site.
    public let buildCommand: String
    /// Custom command to use when starting site runtime.
    public let startCommand: String
    /// The directory where the site build output is located.
    public let outputDirectory: String
    /// Site VCS (Version Control System) installation id.
    public let installationId: String
    /// VCS (Version Control System) Repository ID
    public let providerRepositoryId: String
    /// VCS (Version Control System) branch name
    public let providerBranch: String
    /// Path to site in VCS (Version Control System) repository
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
    /// Machine specification for SSR executions.
    public let runtimeSpecification: String
    /// Site build runtime.
    public let buildRuntime: String
    /// Site framework adapter.
    public let adapter: String
    /// Name of fallback file to use instead of 404 page. If null, Appwrite 404 page will be displayed.
    public let fallbackFile: String
    /// Whether the analytics tracker is injected into pages served on the site&#039;s production domains.
    public let analyticsEnabled: Bool
    /// ID of the analytics property the site reports to. Kept when analytics is turned off, so turning it back on resumes the same property.
    public let analyticsPropertyId: String

    init(
        id: String,
        createdAt: String,
        updatedAt: String,
        name: String,
        description: String,
        enabled: Bool,
        live: Bool,
        logging: Bool,
        framework: String,
        deploymentRetention: Int,
        deploymentId: String,
        deploymentCreatedAt: String,
        deploymentScreenshotLight: String,
        deploymentScreenshotDark: String,
        latestDeploymentId: String,
        latestDeploymentCreatedAt: String,
        latestDeploymentStatus: String,
        scopes: [String],
        vars: [Variable],
        timeout: Int,
        installCommand: String,
        buildCommand: String,
        startCommand: String,
        outputDirectory: String,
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
        buildRuntime: String,
        adapter: String,
        fallbackFile: String,
        analyticsEnabled: Bool,
        analyticsPropertyId: String
    ) {
        self.id = id
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.name = name
        self.description = description
        self.enabled = enabled
        self.live = live
        self.logging = logging
        self.framework = framework
        self.deploymentRetention = deploymentRetention
        self.deploymentId = deploymentId
        self.deploymentCreatedAt = deploymentCreatedAt
        self.deploymentScreenshotLight = deploymentScreenshotLight
        self.deploymentScreenshotDark = deploymentScreenshotDark
        self.latestDeploymentId = latestDeploymentId
        self.latestDeploymentCreatedAt = latestDeploymentCreatedAt
        self.latestDeploymentStatus = latestDeploymentStatus
        self.scopes = scopes
        self.vars = vars
        self.timeout = timeout
        self.installCommand = installCommand
        self.buildCommand = buildCommand
        self.startCommand = startCommand
        self.outputDirectory = outputDirectory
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
        self.buildRuntime = buildRuntime
        self.adapter = adapter
        self.fallbackFile = fallbackFile
        self.analyticsEnabled = analyticsEnabled
        self.analyticsPropertyId = analyticsPropertyId
    }

    public required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        self.id = try container.contains(.id) ? container.decode(String.self, forKey: .id) : ""
        self.createdAt = try container.contains(.createdAt) ? container.decode(String.self, forKey: .createdAt) : ""
        self.updatedAt = try container.contains(.updatedAt) ? container.decode(String.self, forKey: .updatedAt) : ""
        self.name = try container.contains(.name) ? container.decode(String.self, forKey: .name) : ""
        self.description = try container.contains(.description) ? container.decode(String.self, forKey: .description) : ""
        self.enabled = try container.contains(.enabled) ? container.decode(Bool.self, forKey: .enabled) : true
        self.live = try container.contains(.live) ? container.decode(Bool.self, forKey: .live) : true
        self.logging = try container.contains(.logging) ? container.decode(Bool.self, forKey: .logging) : true
        self.framework = try container.contains(.framework) ? container.decode(String.self, forKey: .framework) : ""
        self.deploymentRetention = try container.contains(.deploymentRetention) ? container.decode(Int.self, forKey: .deploymentRetention) : 0
        self.deploymentId = try container.contains(.deploymentId) ? container.decode(String.self, forKey: .deploymentId) : ""
        self.deploymentCreatedAt = try container.contains(.deploymentCreatedAt) ? container.decode(String.self, forKey: .deploymentCreatedAt) : ""
        self.deploymentScreenshotLight = try container.contains(.deploymentScreenshotLight) ? container.decode(String.self, forKey: .deploymentScreenshotLight) : ""
        self.deploymentScreenshotDark = try container.contains(.deploymentScreenshotDark) ? container.decode(String.self, forKey: .deploymentScreenshotDark) : ""
        self.latestDeploymentId = try container.contains(.latestDeploymentId) ? container.decode(String.self, forKey: .latestDeploymentId) : ""
        self.latestDeploymentCreatedAt = try container.contains(.latestDeploymentCreatedAt) ? container.decode(String.self, forKey: .latestDeploymentCreatedAt) : ""
        self.latestDeploymentStatus = try container.contains(.latestDeploymentStatus) ? container.decode(String.self, forKey: .latestDeploymentStatus) : ""
        self.scopes = try container.contains(.scopes) ? container.decode([String].self, forKey: .scopes) : []
        self.vars = try container.contains(.vars) ? container.decode([Variable].self, forKey: .vars) : []
        self.timeout = try container.contains(.timeout) ? container.decode(Int.self, forKey: .timeout) : 15
        self.installCommand = try container.contains(.installCommand) ? container.decode(String.self, forKey: .installCommand) : ""
        self.buildCommand = try container.contains(.buildCommand) ? container.decode(String.self, forKey: .buildCommand) : ""
        self.startCommand = try container.contains(.startCommand) ? container.decode(String.self, forKey: .startCommand) : ""
        self.outputDirectory = try container.contains(.outputDirectory) ? container.decode(String.self, forKey: .outputDirectory) : ""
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
        self.buildRuntime = try container.contains(.buildRuntime) ? container.decode(String.self, forKey: .buildRuntime) : ""
        self.adapter = try container.decode(String.self, forKey: .adapter)
        self.fallbackFile = try container.decode(String.self, forKey: .fallbackFile)
        self.analyticsEnabled = try container.contains(.analyticsEnabled) ? container.decode(Bool.self, forKey: .analyticsEnabled) : false
        self.analyticsPropertyId = try container.contains(.analyticsPropertyId) ? container.decode(String.self, forKey: .analyticsPropertyId) : ""
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(id, forKey: .id)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
        try container.encode(name, forKey: .name)
        try container.encode(description, forKey: .description)
        try container.encode(enabled, forKey: .enabled)
        try container.encode(live, forKey: .live)
        try container.encode(logging, forKey: .logging)
        try container.encode(framework, forKey: .framework)
        try container.encode(deploymentRetention, forKey: .deploymentRetention)
        try container.encode(deploymentId, forKey: .deploymentId)
        try container.encode(deploymentCreatedAt, forKey: .deploymentCreatedAt)
        try container.encode(deploymentScreenshotLight, forKey: .deploymentScreenshotLight)
        try container.encode(deploymentScreenshotDark, forKey: .deploymentScreenshotDark)
        try container.encode(latestDeploymentId, forKey: .latestDeploymentId)
        try container.encode(latestDeploymentCreatedAt, forKey: .latestDeploymentCreatedAt)
        try container.encode(latestDeploymentStatus, forKey: .latestDeploymentStatus)
        try container.encode(scopes, forKey: .scopes)
        try container.encode(vars, forKey: .vars)
        try container.encode(timeout, forKey: .timeout)
        try container.encode(installCommand, forKey: .installCommand)
        try container.encode(buildCommand, forKey: .buildCommand)
        try container.encode(startCommand, forKey: .startCommand)
        try container.encode(outputDirectory, forKey: .outputDirectory)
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
        try container.encode(buildRuntime, forKey: .buildRuntime)
        try container.encode(adapter, forKey: .adapter)
        try container.encode(fallbackFile, forKey: .fallbackFile)
        try container.encode(analyticsEnabled, forKey: .analyticsEnabled)
        try container.encode(analyticsPropertyId, forKey: .analyticsPropertyId)
    }

    public func toMap() -> [String: Any] {
        return [
            "$id": id as Any,
            "$createdAt": createdAt as Any,
            "$updatedAt": updatedAt as Any,
            "name": name as Any,
            "description": description as Any,
            "enabled": enabled as Any,
            "live": live as Any,
            "logging": logging as Any,
            "framework": framework as Any,
            "deploymentRetention": deploymentRetention as Any,
            "deploymentId": deploymentId as Any,
            "deploymentCreatedAt": deploymentCreatedAt as Any,
            "deploymentScreenshotLight": deploymentScreenshotLight as Any,
            "deploymentScreenshotDark": deploymentScreenshotDark as Any,
            "latestDeploymentId": latestDeploymentId as Any,
            "latestDeploymentCreatedAt": latestDeploymentCreatedAt as Any,
            "latestDeploymentStatus": latestDeploymentStatus as Any,
            "scopes": scopes as Any,
            "vars": vars.map { $0.toMap() } as Any,
            "timeout": timeout as Any,
            "installCommand": installCommand as Any,
            "buildCommand": buildCommand as Any,
            "startCommand": startCommand as Any,
            "outputDirectory": outputDirectory as Any,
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
            "buildRuntime": buildRuntime as Any,
            "adapter": adapter as Any,
            "fallbackFile": fallbackFile as Any,
            "analyticsEnabled": analyticsEnabled as Any,
            "analyticsPropertyId": analyticsPropertyId as Any,
        ]
    }

    public static func from(map: [String: Any]) -> Site {
        let defaults: [String: Any] = [
            "$id": "",
            "$createdAt": "",
            "$updatedAt": "",
            "name": "",
            "description": "",
            "enabled": true,
            "live": true,
            "logging": true,
            "framework": "",
            "deploymentRetention": 0,
            "deploymentId": "",
            "deploymentCreatedAt": "",
            "deploymentScreenshotLight": "",
            "deploymentScreenshotDark": "",
            "latestDeploymentId": "",
            "latestDeploymentCreatedAt": "",
            "latestDeploymentStatus": "",
            "scopes": [Any](),
            "vars": [Any](),
            "timeout": 15,
            "installCommand": "",
            "buildCommand": "",
            "startCommand": "",
            "outputDirectory": "",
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
            "buildRuntime": "",
            "analyticsEnabled": false,
            "analyticsPropertyId": "",
        ]
        let map = defaults.merging(map) { _, new in new }

        return Site(
            id: map["$id"] as! String,
            createdAt: map["$createdAt"] as! String,
            updatedAt: map["$updatedAt"] as! String,
            name: map["name"] as! String,
            description: map["description"] as! String,
            enabled: map["enabled"] as! Bool,
            live: map["live"] as! Bool,
            logging: map["logging"] as! Bool,
            framework: map["framework"] as! String,
            deploymentRetention: map["deploymentRetention"] as! Int,
            deploymentId: map["deploymentId"] as! String,
            deploymentCreatedAt: map["deploymentCreatedAt"] as! String,
            deploymentScreenshotLight: map["deploymentScreenshotLight"] as! String,
            deploymentScreenshotDark: map["deploymentScreenshotDark"] as! String,
            latestDeploymentId: map["latestDeploymentId"] as! String,
            latestDeploymentCreatedAt: map["latestDeploymentCreatedAt"] as! String,
            latestDeploymentStatus: map["latestDeploymentStatus"] as! String,
            scopes: map["scopes"] as! [String],
            vars: (map["vars"] as! [[String: Any]]).map { Variable.from(map: $0) },
            timeout: map["timeout"] as! Int,
            installCommand: map["installCommand"] as! String,
            buildCommand: map["buildCommand"] as! String,
            startCommand: map["startCommand"] as! String,
            outputDirectory: map["outputDirectory"] as! String,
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
            buildRuntime: map["buildRuntime"] as! String,
            adapter: map["adapter"] as! String,
            fallbackFile: map["fallbackFile"] as! String,
            analyticsEnabled: map["analyticsEnabled"] as! Bool,
            analyticsPropertyId: map["analyticsPropertyId"] as! String
        )
    }
}
