import AppwriteEnums
import AppwriteModels
import AsyncHTTPClient
import Foundation
import JSONCodable
import NIO

/// The Project service allows you to manage all the projects in your Appwrite server.
open class Project: Service {

    ///
    /// Get a project.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func get<T>(
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Get a project.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func get() async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await get(
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Delete a project.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func delete() async throws -> Any {
        let apiPath: String = "/project"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Update properties of a specific auth method. Use this endpoint to enable or
    /// disable a method in your project.
    ///
    /// - Parameters:
    ///   - methodId: AppwriteEnums.ProjectAuthMethodId
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateAuthMethod<T>(
        methodId: AppwriteEnums.ProjectAuthMethodId,
        enabled: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/auth-methods/{methodId}"
            .replacingOccurrences(of: "{methodId}", with: try Client.encodePath(methodId.rawValue))

        let apiParams: [String: Any?] = [
            "enabled": enabled
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update properties of a specific auth method. Use this endpoint to enable or
    /// disable a method in your project.
    ///
    /// - Parameters:
    ///   - methodId: AppwriteEnums.ProjectAuthMethodId
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateAuthMethod(
        methodId: AppwriteEnums.ProjectAuthMethodId,
        enabled: Bool
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateAuthMethod(
            methodId: methodId,
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Get a list of all environments of the project. You can use the query params
    /// to filter your results. An environment is listed by its ID, the one passed
    /// in the `X-Appwrite-Environment` header to act in it.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.EnvironmentList
    ///
    open func listEnvironments(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.EnvironmentList {
        let apiPath: String = "/project/environments"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.EnvironmentList = { response in
            return AppwriteModels.EnvironmentList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Create a new environment of the project. An environment is a separate
    /// project in the same organization and region, with its own resources and
    /// users. Its usage is billed under the project it belongs to. Requests act in
    /// the environment when they carry the project's ID in the
    /// `X-Appwrite-Project` header and the environment's ID in the
    /// `X-Appwrite-Environment` header; the environment has no project ID of its
    /// own to pass.
    ///
    /// Pass `resources` to copy the project into the environment. The environment
    /// is returned at once and the copy runs as a migration of the environment,
    /// listed by its migrations routes and announced on its `migrations.*`
    /// realtime events; a resource whose ID can be chosen keeps it. Users are
    /// copied newest first and at most 90 of them, so the environment keeps room
    /// under its limit of 100 users for test accounts, and the memberships of
    /// users left behind are not copied.
    ///
    /// - Parameters:
    ///   - environmentId: String
    ///   - name: String
    ///   - resources: [AppwriteEnums.EnvironmentResource] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Environment
    ///
    open func createEnvironment(
        environmentId: String,
        name: String,
        resources: [AppwriteEnums.EnvironmentResource]? = nil
    ) async throws -> AppwriteModels.Environment {
        let apiPath: String = "/project/environments"

        let apiParams: [String: Any?] = [
            "environmentId": environmentId,
            "name": name,
            "resources": resources?.map { $0.rawValue },
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Environment = { response in
            return AppwriteModels.Environment.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get an environment of the project by its ID, the one passed in the
    /// `X-Appwrite-Environment` header to act in it.
    ///
    /// - Parameters:
    ///   - environmentId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Environment
    ///
    open func getEnvironment(
        environmentId: String
    ) async throws -> AppwriteModels.Environment {
        if environmentId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"environmentId\"")
        }

        let apiPath: String = "/project/environments/{environmentId}"
            .replacingOccurrences(of: "{environmentId}", with: try Client.encodePath(environmentId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Environment = { response in
            return AppwriteModels.Environment.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the name of an environment of the project. The environment ID cannot
    /// be changed.
    ///
    /// - Parameters:
    ///   - environmentId: String
    ///   - name: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Environment
    ///
    open func updateEnvironment(
        environmentId: String,
        name: String
    ) async throws -> AppwriteModels.Environment {
        if environmentId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"environmentId\"")
        }

        let apiPath: String = "/project/environments/{environmentId}"
            .replacingOccurrences(of: "{environmentId}", with: try Client.encodePath(environmentId))

        let apiParams: [String: Any?] = [
            "name": name
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Environment = { response in
            return AppwriteModels.Environment.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete an environment of the project, with all of its resources and users.
    ///
    /// - Parameters:
    ///   - environmentId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteEnvironment(
        environmentId: String
    ) async throws -> Any {
        if environmentId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"environmentId\"")
        }

        let apiPath: String = "/project/environments/{environmentId}"
            .replacingOccurrences(of: "{environmentId}", with: try Client.encodePath(environmentId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Get a list of all API keys from the current project.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.KeyList
    ///
    open func listKeys(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.KeyList {
        let apiPath: String = "/project/keys"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.KeyList = { response in
            return AppwriteModels.KeyList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Create a new ephemeral API key. It's recommended to have multiple API keys
    /// with strict scopes for separate functions within your project.
    ///
    /// You can also create a standard API key if you need a longer-lived key
    /// instead.
    ///
    /// - Parameters:
    ///   - scopes: [AppwriteEnums.ProjectKeyScopes]
    ///   - duration: Int
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.EphemeralKey
    ///
    open func createEphemeralKey(
        scopes: [AppwriteEnums.ProjectKeyScopes],
        duration: Int
    ) async throws -> AppwriteModels.EphemeralKey {
        let apiPath: String = "/project/keys/ephemeral"

        let apiParams: [String: Any?] = [
            "scopes": scopes.map { $0.rawValue },
            "duration": duration,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.EphemeralKey = { response in
            return AppwriteModels.EphemeralKey.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get a key by its unique ID.
    ///
    /// - Parameters:
    ///   - keyId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Key
    ///
    open func getKey(
        keyId: String
    ) async throws -> AppwriteModels.Key {
        if keyId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"keyId\"")
        }

        let apiPath: String = "/project/keys/{keyId}"
            .replacingOccurrences(of: "{keyId}", with: try Client.encodePath(keyId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Key = { response in
            return AppwriteModels.Key.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update a key by its unique ID. Use this endpoint to update the name,
    /// scopes, or expiration time of an API key.
    ///
    /// - Parameters:
    ///   - keyId: String
    ///   - name: String
    ///   - scopes: [AppwriteEnums.ProjectKeyScopes]
    ///   - expire: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Key
    ///
    open func updateKey(
        keyId: String,
        name: String,
        scopes: [AppwriteEnums.ProjectKeyScopes],
        expire: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.Key {
        if keyId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"keyId\"")
        }

        let apiPath: String = "/project/keys/{keyId}"
            .replacingOccurrences(of: "{keyId}", with: try Client.encodePath(keyId))

        let apiParams: [String: Any?] = [
            "name": name,
            "scopes": scopes.map { $0.rawValue },
            "expire": expire,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Key = { response in
            return AppwriteModels.Key.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete a key by its unique ID. Once deleted, the key can no longer be used
    /// to authenticate API calls.
    ///
    /// - Parameters:
    ///   - keyId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteKey(
        keyId: String
    ) async throws -> Any {
        if keyId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"keyId\"")
        }

        let apiPath: String = "/project/keys/{keyId}"
            .replacingOccurrences(of: "{keyId}", with: try Client.encodePath(keyId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Update the project labels. Labels can be used to easily filter projects in
    /// an organization.
    ///
    /// - Parameters:
    ///   - labels: [String]
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateLabels<T>(
        labels: [String],
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/labels"

        let apiParams: [String: Any?] = [
            "labels": labels
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update the project labels. Labels can be used to easily filter projects in
    /// an organization.
    ///
    /// - Parameters:
    ///   - labels: [String]
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateLabels(
        labels: [String]
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateLabels(
            labels: labels,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update the LDAP configuration for your project. Use this endpoint to
    /// connect your project to an LDAP directory, such as OpenLDAP or Active
    /// Directory, so users can sign in with their directory credentials. Omitted
    /// parameters keep their stored value. Enabling LDAP connects to the directory
    /// and binds as the service account, so a project cannot be left enabled with
    /// a configuration that cannot sign anyone in.
    ///
    /// - Parameters:
    ///   - enabled: Bool (optional)
    ///   - hosts: [String] (optional)
    ///   - port: Int (optional)
    ///   - encryption: AppwriteEnums.ProjectLDAPEncryption (optional)
    ///   - verification: Bool (optional)
    ///   - certificate: String (optional)
    ///   - timeout: Int (optional)
    ///   - baseDn: String (optional)
    ///   - bindDn: String (optional)
    ///   - bindPassword: String (optional)
    ///   - userFilter: String (optional)
    ///   - requiredGroupDn: String (optional)
    ///   - idAttribute: String (optional)
    ///   - emailAttribute: String (optional)
    ///   - nameAttribute: String (optional)
    ///   - phoneAttribute: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateLDAP<T>(
        enabled: Bool? = nil,
        hosts: [String]? = nil,
        port: Int? = nil,
        encryption: AppwriteEnums.ProjectLDAPEncryption? = nil,
        verification: Bool? = nil,
        certificate: String? = nil,
        timeout: Int? = nil,
        baseDn: String? = nil,
        bindDn: String? = nil,
        bindPassword: String? = nil,
        userFilter: String? = nil,
        requiredGroupDn: String? = nil,
        idAttribute: String? = nil,
        emailAttribute: String? = nil,
        nameAttribute: String? = nil,
        phoneAttribute: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/ldap"

        let apiParams: [String: Any?] = [
            "enabled": enabled,
            "hosts": hosts,
            "port": port,
            "encryption": encryption?.rawValue,
            "verification": verification,
            "certificate": certificate,
            "timeout": timeout,
            "baseDn": baseDn,
            "bindDn": bindDn,
            "bindPassword": bindPassword,
            "userFilter": userFilter,
            "requiredGroupDn": requiredGroupDn,
            "idAttribute": idAttribute,
            "emailAttribute": emailAttribute,
            "nameAttribute": nameAttribute,
            "phoneAttribute": phoneAttribute,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update the LDAP configuration for your project. Use this endpoint to
    /// connect your project to an LDAP directory, such as OpenLDAP or Active
    /// Directory, so users can sign in with their directory credentials. Omitted
    /// parameters keep their stored value. Enabling LDAP connects to the directory
    /// and binds as the service account, so a project cannot be left enabled with
    /// a configuration that cannot sign anyone in.
    ///
    /// - Parameters:
    ///   - enabled: Bool (optional)
    ///   - hosts: [String] (optional)
    ///   - port: Int (optional)
    ///   - encryption: AppwriteEnums.ProjectLDAPEncryption (optional)
    ///   - verification: Bool (optional)
    ///   - certificate: String (optional)
    ///   - timeout: Int (optional)
    ///   - baseDn: String (optional)
    ///   - bindDn: String (optional)
    ///   - bindPassword: String (optional)
    ///   - userFilter: String (optional)
    ///   - requiredGroupDn: String (optional)
    ///   - idAttribute: String (optional)
    ///   - emailAttribute: String (optional)
    ///   - nameAttribute: String (optional)
    ///   - phoneAttribute: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateLDAP(
        enabled: Bool? = nil,
        hosts: [String]? = nil,
        port: Int? = nil,
        encryption: AppwriteEnums.ProjectLDAPEncryption? = nil,
        verification: Bool? = nil,
        certificate: String? = nil,
        timeout: Int? = nil,
        baseDn: String? = nil,
        bindDn: String? = nil,
        bindPassword: String? = nil,
        userFilter: String? = nil,
        requiredGroupDn: String? = nil,
        idAttribute: String? = nil,
        emailAttribute: String? = nil,
        nameAttribute: String? = nil,
        phoneAttribute: String? = nil
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateLDAP(
            enabled: enabled,
            hosts: hosts,
            port: port,
            encryption: encryption,
            verification: verification,
            certificate: certificate,
            timeout: timeout,
            baseDn: baseDn,
            bindDn: bindDn,
            bindPassword: bindPassword,
            userFilter: userFilter,
            requiredGroupDn: requiredGroupDn,
            idAttribute: idAttribute,
            emailAttribute: emailAttribute,
            nameAttribute: nameAttribute,
            phoneAttribute: phoneAttribute,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Test the stored LDAP configuration against the directory without signing
    /// anyone in. Connects to the directory, binds as the service account and
    /// reads the base DN. Pass a username to also look the user up and check the
    /// required group, and a password to also verify it. The error names the step
    /// that failed.
    ///
    /// - Parameters:
    ///   - username: String (optional)
    ///   - password: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func createLDAPTest(
        username: String? = nil,
        password: String? = nil
    ) async throws -> Any {
        let apiPath: String = "/project/ldap/tests"

        let apiParams: [String: Any?] = [
            "username": username,
            "password": password,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Get a list of all mock phones in the project. This endpoint returns an
    /// array of all mock phones and their OTPs.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MockNumberList
    ///
    open func listMockPhones(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.MockNumberList {
        let apiPath: String = "/project/mock-phones"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MockNumberList = { response in
            return AppwriteModels.MockNumberList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Create a new mock phone for your project. Use this endpoint to register a
    /// mock phone number and its sign-in OTP for your testers.
    ///
    /// - Parameters:
    ///   - number: String
    ///   - otp: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MockNumber
    ///
    open func createMockPhone(
        number: String,
        otp: String
    ) async throws -> AppwriteModels.MockNumber {
        let apiPath: String = "/project/mock-phones"

        let apiParams: [String: Any?] = [
            "number": number,
            "otp": otp,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MockNumber = { response in
            return AppwriteModels.MockNumber.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get a mock phone by its unique number. This endpoint returns the mock
    /// phone's OTP.
    ///
    /// - Parameters:
    ///   - number: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MockNumber
    ///
    open func getMockPhone(
        number: String
    ) async throws -> AppwriteModels.MockNumber {
        if number.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"number\"")
        }

        let apiPath: String = "/project/mock-phones/{number}"
            .replacingOccurrences(of: "{number}", with: try Client.encodePath(number))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MockNumber = { response in
            return AppwriteModels.MockNumber.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update a mock phone by its unique number. Use this endpoint to update the
    /// mock phone's OTP.
    ///
    /// - Parameters:
    ///   - number: String
    ///   - otp: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MockNumber
    ///
    open func updateMockPhone(
        number: String,
        otp: String
    ) async throws -> AppwriteModels.MockNumber {
        if number.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"number\"")
        }

        let apiPath: String = "/project/mock-phones/{number}"
            .replacingOccurrences(of: "{number}", with: try Client.encodePath(number))

        let apiParams: [String: Any?] = [
            "otp": otp
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MockNumber = { response in
            return AppwriteModels.MockNumber.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete a mock phone by its unique number. This endpoint removes the mock
    /// phone and its OTP configuration from the project.
    ///
    /// - Parameters:
    ///   - number: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteMockPhone(
        number: String
    ) async throws -> Any {
        if number.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"number\"")
        }

        let apiPath: String = "/project/mock-phones/{number}"
            .replacingOccurrences(of: "{number}", with: try Client.encodePath(number))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Get a list of all OAuth2 providers supported by the server, along with the
    /// project's configuration for each. Credential fields are write-only and
    /// always returned empty.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2ProviderList
    ///
    open func listOAuth2Providers(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2ProviderList {
        let apiPath: String = "/project/oauth2"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2ProviderList = { response in
            return AppwriteModels.OAuth2ProviderList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the OAuth2 server (OIDC provider) configuration.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    ///   - authorizationUrl: String
    ///   - scopes: [String] (optional)
    ///   - authorizationDetailsTypes: [String] (optional)
    ///   - accessTokenDuration: Int (optional)
    ///   - refreshTokenDuration: Int (optional)
    ///   - publicAccessTokenDuration: Int (optional)
    ///   - publicRefreshTokenDuration: Int (optional)
    ///   - installationAccessTokenDuration: Int (optional)
    ///   - confidentialPkce: Bool (optional)
    ///   - verificationUrl: String (optional)
    ///   - userCodeLength: Int (optional)
    ///   - userCodeFormat: String (optional)
    ///   - deviceCodeDuration: Int (optional)
    ///   - defaultScopes: [String] (optional)
    ///   - installationScopes: [String] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateOAuth2Server<T>(
        enabled: Bool,
        authorizationUrl: String,
        scopes: [String]? = nil,
        authorizationDetailsTypes: [String]? = nil,
        accessTokenDuration: Int? = nil,
        refreshTokenDuration: Int? = nil,
        publicAccessTokenDuration: Int? = nil,
        publicRefreshTokenDuration: Int? = nil,
        installationAccessTokenDuration: Int? = nil,
        confidentialPkce: Bool? = nil,
        verificationUrl: String? = nil,
        userCodeLength: Int? = nil,
        userCodeFormat: String? = nil,
        deviceCodeDuration: Int? = nil,
        defaultScopes: [String]? = nil,
        installationScopes: [String]? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/oauth2-server"

        let apiParams: [String: Any?] = [
            "enabled": enabled,
            "authorizationUrl": authorizationUrl,
            "scopes": scopes,
            "authorizationDetailsTypes": authorizationDetailsTypes,
            "accessTokenDuration": accessTokenDuration,
            "refreshTokenDuration": refreshTokenDuration,
            "publicAccessTokenDuration": publicAccessTokenDuration,
            "publicRefreshTokenDuration": publicRefreshTokenDuration,
            "installationAccessTokenDuration": installationAccessTokenDuration,
            "confidentialPkce": confidentialPkce,
            "verificationUrl": verificationUrl,
            "userCodeLength": userCodeLength,
            "userCodeFormat": userCodeFormat,
            "deviceCodeDuration": deviceCodeDuration,
            "defaultScopes": defaultScopes,
            "installationScopes": installationScopes,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update the OAuth2 server (OIDC provider) configuration.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    ///   - authorizationUrl: String
    ///   - scopes: [String] (optional)
    ///   - authorizationDetailsTypes: [String] (optional)
    ///   - accessTokenDuration: Int (optional)
    ///   - refreshTokenDuration: Int (optional)
    ///   - publicAccessTokenDuration: Int (optional)
    ///   - publicRefreshTokenDuration: Int (optional)
    ///   - installationAccessTokenDuration: Int (optional)
    ///   - confidentialPkce: Bool (optional)
    ///   - verificationUrl: String (optional)
    ///   - userCodeLength: Int (optional)
    ///   - userCodeFormat: String (optional)
    ///   - deviceCodeDuration: Int (optional)
    ///   - defaultScopes: [String] (optional)
    ///   - installationScopes: [String] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateOAuth2Server(
        enabled: Bool,
        authorizationUrl: String,
        scopes: [String]? = nil,
        authorizationDetailsTypes: [String]? = nil,
        accessTokenDuration: Int? = nil,
        refreshTokenDuration: Int? = nil,
        publicAccessTokenDuration: Int? = nil,
        publicRefreshTokenDuration: Int? = nil,
        installationAccessTokenDuration: Int? = nil,
        confidentialPkce: Bool? = nil,
        verificationUrl: String? = nil,
        userCodeLength: Int? = nil,
        userCodeFormat: String? = nil,
        deviceCodeDuration: Int? = nil,
        defaultScopes: [String]? = nil,
        installationScopes: [String]? = nil
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateOAuth2Server(
            enabled: enabled,
            authorizationUrl: authorizationUrl,
            scopes: scopes,
            authorizationDetailsTypes: authorizationDetailsTypes,
            accessTokenDuration: accessTokenDuration,
            refreshTokenDuration: refreshTokenDuration,
            publicAccessTokenDuration: publicAccessTokenDuration,
            publicRefreshTokenDuration: publicRefreshTokenDuration,
            installationAccessTokenDuration: installationAccessTokenDuration,
            confidentialPkce: confidentialPkce,
            verificationUrl: verificationUrl,
            userCodeLength: userCodeLength,
            userCodeFormat: userCodeFormat,
            deviceCodeDuration: deviceCodeDuration,
            defaultScopes: defaultScopes,
            installationScopes: installationScopes,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update the project OAuth2 Amazon configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Amazon
    ///
    open func updateOAuth2Amazon(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Amazon {
        let apiPath: String = "/project/oauth2/amazon"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Amazon = { response in
            return AppwriteModels.OAuth2Amazon.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Apple configuration.
    ///
    /// - Parameters:
    ///   - serviceId: String (optional)
    ///   - keyId: String (optional)
    ///   - teamId: String (optional)
    ///   - p8File: String (optional)
    ///   - enabled: Bool (optional)
    ///   - nativeClientIds: [String] (optional)
    ///   - nativeEnabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Apple
    ///
    open func updateOAuth2Apple(
        serviceId: String? = nil,
        keyId: String? = nil,
        teamId: String? = nil,
        p8File: String? = nil,
        enabled: Bool? = nil,
        nativeClientIds: [String]? = nil,
        nativeEnabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Apple {
        let apiPath: String = "/project/oauth2/apple"

        let apiParams: [String: Any?] = [
            "serviceId": serviceId,
            "keyId": keyId,
            "teamId": teamId,
            "p8File": p8File,
            "enabled": enabled,
            "nativeClientIds": nativeClientIds,
            "nativeEnabled": nativeEnabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Apple = { response in
            return AppwriteModels.OAuth2Apple.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Appwrite configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Appwrite
    ///
    open func updateOAuth2Appwrite(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Appwrite {
        let apiPath: String = "/project/oauth2/appwrite"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Appwrite = { response in
            return AppwriteModels.OAuth2Appwrite.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Atlassian configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Atlassian
    ///
    open func updateOAuth2Atlassian(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Atlassian {
        let apiPath: String = "/project/oauth2/atlassian"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Atlassian = { response in
            return AppwriteModels.OAuth2Atlassian.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Auth0 configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - endpoint: String (optional)
    ///   - enabled: Bool (optional)
    ///   - prompt: [AppwriteEnums.ProjectOAuth2Auth0Prompt] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Auth0
    ///
    open func updateOAuth2Auth0(
        clientId: String? = nil,
        clientSecret: String? = nil,
        endpoint: String? = nil,
        enabled: Bool? = nil,
        prompt: [AppwriteEnums.ProjectOAuth2Auth0Prompt]? = nil
    ) async throws -> AppwriteModels.OAuth2Auth0 {
        let apiPath: String = "/project/oauth2/auth0"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "endpoint": endpoint,
            "enabled": enabled,
            "prompt": prompt?.map { $0.rawValue },
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Auth0 = { response in
            return AppwriteModels.OAuth2Auth0.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Authentik configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - endpoint: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Authentik
    ///
    open func updateOAuth2Authentik(
        clientId: String? = nil,
        clientSecret: String? = nil,
        endpoint: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Authentik {
        let apiPath: String = "/project/oauth2/authentik"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "endpoint": endpoint,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Authentik = { response in
            return AppwriteModels.OAuth2Authentik.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Autodesk configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Autodesk
    ///
    open func updateOAuth2Autodesk(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Autodesk {
        let apiPath: String = "/project/oauth2/autodesk"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Autodesk = { response in
            return AppwriteModels.OAuth2Autodesk.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Bird configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Bird
    ///
    open func updateOAuth2Bird(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Bird {
        let apiPath: String = "/project/oauth2/bird"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Bird = { response in
            return AppwriteModels.OAuth2Bird.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Bitbucket configuration.
    ///
    /// - Parameters:
    ///   - key: String (optional)
    ///   - secret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Bitbucket
    ///
    open func updateOAuth2Bitbucket(
        key: String? = nil,
        secret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Bitbucket {
        let apiPath: String = "/project/oauth2/bitbucket"

        let apiParams: [String: Any?] = [
            "key": key,
            "secret": secret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Bitbucket = { response in
            return AppwriteModels.OAuth2Bitbucket.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Bitly configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Bitly
    ///
    open func updateOAuth2Bitly(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Bitly {
        let apiPath: String = "/project/oauth2/bitly"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Bitly = { response in
            return AppwriteModels.OAuth2Bitly.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Box configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Box
    ///
    open func updateOAuth2Box(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Box {
        let apiPath: String = "/project/oauth2/box"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Box = { response in
            return AppwriteModels.OAuth2Box.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Clerk configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - endpoint: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Clerk
    ///
    open func updateOAuth2Clerk(
        clientId: String? = nil,
        clientSecret: String? = nil,
        endpoint: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Clerk {
        let apiPath: String = "/project/oauth2/clerk"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "endpoint": endpoint,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Clerk = { response in
            return AppwriteModels.OAuth2Clerk.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Cloudflare configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Cloudflare
    ///
    open func updateOAuth2Cloudflare(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Cloudflare {
        let apiPath: String = "/project/oauth2/cloudflare"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Cloudflare = { response in
            return AppwriteModels.OAuth2Cloudflare.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Dailymotion configuration.
    ///
    /// - Parameters:
    ///   - apiKey: String (optional)
    ///   - apiSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Dailymotion
    ///
    open func updateOAuth2Dailymotion(
        apiKey: String? = nil,
        apiSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Dailymotion {
        let apiPath: String = "/project/oauth2/dailymotion"

        let apiParams: [String: Any?] = [
            "apiKey": apiKey,
            "apiSecret": apiSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Dailymotion = { response in
            return AppwriteModels.OAuth2Dailymotion.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Discord configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    ///   - prompt: [AppwriteEnums.ProjectOAuth2DiscordPrompt] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Discord
    ///
    open func updateOAuth2Discord(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil,
        prompt: [AppwriteEnums.ProjectOAuth2DiscordPrompt]? = nil
    ) async throws -> AppwriteModels.OAuth2Discord {
        let apiPath: String = "/project/oauth2/discord"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
            "prompt": prompt?.map { $0.rawValue },
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Discord = { response in
            return AppwriteModels.OAuth2Discord.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Disqus configuration.
    ///
    /// - Parameters:
    ///   - publicKey: String (optional)
    ///   - secretKey: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Disqus
    ///
    open func updateOAuth2Disqus(
        publicKey: String? = nil,
        secretKey: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Disqus {
        let apiPath: String = "/project/oauth2/disqus"

        let apiParams: [String: Any?] = [
            "publicKey": publicKey,
            "secretKey": secretKey,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Disqus = { response in
            return AppwriteModels.OAuth2Disqus.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Dropbox configuration.
    ///
    /// - Parameters:
    ///   - appKey: String (optional)
    ///   - appSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Dropbox
    ///
    open func updateOAuth2Dropbox(
        appKey: String? = nil,
        appSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Dropbox {
        let apiPath: String = "/project/oauth2/dropbox"

        let apiParams: [String: Any?] = [
            "appKey": appKey,
            "appSecret": appSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Dropbox = { response in
            return AppwriteModels.OAuth2Dropbox.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Etsy configuration.
    ///
    /// - Parameters:
    ///   - keyString: String (optional)
    ///   - sharedSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Etsy
    ///
    open func updateOAuth2Etsy(
        keyString: String? = nil,
        sharedSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Etsy {
        let apiPath: String = "/project/oauth2/etsy"

        let apiParams: [String: Any?] = [
            "keyString": keyString,
            "sharedSecret": sharedSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Etsy = { response in
            return AppwriteModels.OAuth2Etsy.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Facebook configuration.
    ///
    /// - Parameters:
    ///   - appId: String (optional)
    ///   - appSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Facebook
    ///
    open func updateOAuth2Facebook(
        appId: String? = nil,
        appSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Facebook {
        let apiPath: String = "/project/oauth2/facebook"

        let apiParams: [String: Any?] = [
            "appId": appId,
            "appSecret": appSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Facebook = { response in
            return AppwriteModels.OAuth2Facebook.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Figma configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Figma
    ///
    open func updateOAuth2Figma(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Figma {
        let apiPath: String = "/project/oauth2/figma"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Figma = { response in
            return AppwriteModels.OAuth2Figma.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 FusionAuth configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - endpoint: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2FusionAuth
    ///
    open func updateOAuth2FusionAuth(
        clientId: String? = nil,
        clientSecret: String? = nil,
        endpoint: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2FusionAuth {
        let apiPath: String = "/project/oauth2/fusionauth"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "endpoint": endpoint,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2FusionAuth = { response in
            return AppwriteModels.OAuth2FusionAuth.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 GitHub configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    ///   - prompt: [AppwriteEnums.ProjectOAuth2GitHubPrompt] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Github
    ///
    open func updateOAuth2GitHub(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil,
        prompt: [AppwriteEnums.ProjectOAuth2GitHubPrompt]? = nil
    ) async throws -> AppwriteModels.OAuth2Github {
        let apiPath: String = "/project/oauth2/github"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
            "prompt": prompt?.map { $0.rawValue },
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Github = { response in
            return AppwriteModels.OAuth2Github.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Gitlab configuration.
    ///
    /// - Parameters:
    ///   - applicationId: String (optional)
    ///   - secret: String (optional)
    ///   - endpoint: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Gitlab
    ///
    open func updateOAuth2Gitlab(
        applicationId: String? = nil,
        secret: String? = nil,
        endpoint: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Gitlab {
        let apiPath: String = "/project/oauth2/gitlab"

        let apiParams: [String: Any?] = [
            "applicationId": applicationId,
            "secret": secret,
            "endpoint": endpoint,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Gitlab = { response in
            return AppwriteModels.OAuth2Gitlab.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Google configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - prompt: [AppwriteEnums.ProjectOAuth2GooglePrompt] (optional)
    ///   - enabled: Bool (optional)
    ///   - nativeClientIds: [String] (optional)
    ///   - nativeEnabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Google
    ///
    open func updateOAuth2Google(
        clientId: String? = nil,
        clientSecret: String? = nil,
        prompt: [AppwriteEnums.ProjectOAuth2GooglePrompt]? = nil,
        enabled: Bool? = nil,
        nativeClientIds: [String]? = nil,
        nativeEnabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Google {
        let apiPath: String = "/project/oauth2/google"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "prompt": prompt?.map { $0.rawValue },
            "enabled": enabled,
            "nativeClientIds": nativeClientIds,
            "nativeEnabled": nativeEnabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Google = { response in
            return AppwriteModels.OAuth2Google.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Hugging Face configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2HuggingFace
    ///
    open func updateOAuth2HuggingFace(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2HuggingFace {
        let apiPath: String = "/project/oauth2/huggingface"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2HuggingFace = { response in
            return AppwriteModels.OAuth2HuggingFace.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Instagram configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Instagram
    ///
    open func updateOAuth2Instagram(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Instagram {
        let apiPath: String = "/project/oauth2/instagram"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Instagram = { response in
            return AppwriteModels.OAuth2Instagram.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Kakao configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    ///   - prompt: [AppwriteEnums.ProjectOAuth2KakaoPrompt] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Kakao
    ///
    open func updateOAuth2Kakao(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil,
        prompt: [AppwriteEnums.ProjectOAuth2KakaoPrompt]? = nil
    ) async throws -> AppwriteModels.OAuth2Kakao {
        let apiPath: String = "/project/oauth2/kakao"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
            "prompt": prompt?.map { $0.rawValue },
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Kakao = { response in
            return AppwriteModels.OAuth2Kakao.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Keycloak configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - endpoint: String (optional)
    ///   - realmName: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Keycloak
    ///
    open func updateOAuth2Keycloak(
        clientId: String? = nil,
        clientSecret: String? = nil,
        endpoint: String? = nil,
        realmName: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Keycloak {
        let apiPath: String = "/project/oauth2/keycloak"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "endpoint": endpoint,
            "realmName": realmName,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Keycloak = { response in
            return AppwriteModels.OAuth2Keycloak.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Kick configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Kick
    ///
    open func updateOAuth2Kick(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Kick {
        let apiPath: String = "/project/oauth2/kick"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Kick = { response in
            return AppwriteModels.OAuth2Kick.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 LINE configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Line
    ///
    open func updateOAuth2Line(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Line {
        let apiPath: String = "/project/oauth2/line"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Line = { response in
            return AppwriteModels.OAuth2Line.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Linear configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Linear
    ///
    open func updateOAuth2Linear(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Linear {
        let apiPath: String = "/project/oauth2/linear"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Linear = { response in
            return AppwriteModels.OAuth2Linear.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Linkedin configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - primaryClientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Linkedin
    ///
    open func updateOAuth2Linkedin(
        clientId: String? = nil,
        primaryClientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Linkedin {
        let apiPath: String = "/project/oauth2/linkedin"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "primaryClientSecret": primaryClientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Linkedin = { response in
            return AppwriteModels.OAuth2Linkedin.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Microsoft configuration.
    ///
    /// - Parameters:
    ///   - applicationId: String (optional)
    ///   - applicationSecret: String (optional)
    ///   - tenant: String (optional)
    ///   - enabled: Bool (optional)
    ///   - prompt: [AppwriteEnums.ProjectOAuth2MicrosoftPrompt] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Microsoft
    ///
    open func updateOAuth2Microsoft(
        applicationId: String? = nil,
        applicationSecret: String? = nil,
        tenant: String? = nil,
        enabled: Bool? = nil,
        prompt: [AppwriteEnums.ProjectOAuth2MicrosoftPrompt]? = nil
    ) async throws -> AppwriteModels.OAuth2Microsoft {
        let apiPath: String = "/project/oauth2/microsoft"

        let apiParams: [String: Any?] = [
            "applicationId": applicationId,
            "applicationSecret": applicationSecret,
            "tenant": tenant,
            "enabled": enabled,
            "prompt": prompt?.map { $0.rawValue },
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Microsoft = { response in
            return AppwriteModels.OAuth2Microsoft.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Naver configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Naver
    ///
    open func updateOAuth2Naver(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Naver {
        let apiPath: String = "/project/oauth2/naver"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Naver = { response in
            return AppwriteModels.OAuth2Naver.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Netlify configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Netlify
    ///
    open func updateOAuth2Netlify(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Netlify {
        let apiPath: String = "/project/oauth2/netlify"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Netlify = { response in
            return AppwriteModels.OAuth2Netlify.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Notion configuration.
    ///
    /// - Parameters:
    ///   - oauthClientId: String (optional)
    ///   - oauthClientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Notion
    ///
    open func updateOAuth2Notion(
        oauthClientId: String? = nil,
        oauthClientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Notion {
        let apiPath: String = "/project/oauth2/notion"

        let apiParams: [String: Any?] = [
            "oauthClientId": oauthClientId,
            "oauthClientSecret": oauthClientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Notion = { response in
            return AppwriteModels.OAuth2Notion.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Oidc configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - wellKnownURL: String (optional)
    ///   - authorizationURL: String (optional)
    ///   - tokenURL: String (optional)
    ///   - userInfoURL: String (optional)
    ///   - prompt: [AppwriteEnums.ProjectOAuth2OidcPrompt] (optional)
    ///   - maxAge: Int (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Oidc
    ///
    open func updateOAuth2Oidc(
        clientId: String? = nil,
        clientSecret: String? = nil,
        wellKnownURL: String? = nil,
        authorizationURL: String? = nil,
        tokenURL: String? = nil,
        userInfoURL: String? = nil,
        prompt: [AppwriteEnums.ProjectOAuth2OidcPrompt]? = nil,
        maxAge: Int? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Oidc {
        let apiPath: String = "/project/oauth2/oidc"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "wellKnownURL": wellKnownURL,
            "authorizationURL": authorizationURL,
            "tokenURL": tokenURL,
            "userInfoURL": userInfoURL,
            "prompt": prompt?.map { $0.rawValue },
            "maxAge": maxAge,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Oidc = { response in
            return AppwriteModels.OAuth2Oidc.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Okta configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - domain: String (optional)
    ///   - authorizationServerId: String (optional)
    ///   - enabled: Bool (optional)
    ///   - prompt: [AppwriteEnums.ProjectOAuth2OktaPrompt] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Okta
    ///
    open func updateOAuth2Okta(
        clientId: String? = nil,
        clientSecret: String? = nil,
        domain: String? = nil,
        authorizationServerId: String? = nil,
        enabled: Bool? = nil,
        prompt: [AppwriteEnums.ProjectOAuth2OktaPrompt]? = nil
    ) async throws -> AppwriteModels.OAuth2Okta {
        let apiPath: String = "/project/oauth2/okta"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "domain": domain,
            "authorizationServerId": authorizationServerId,
            "enabled": enabled,
            "prompt": prompt?.map { $0.rawValue },
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Okta = { response in
            return AppwriteModels.OAuth2Okta.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Patreon configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Patreon
    ///
    open func updateOAuth2Patreon(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Patreon {
        let apiPath: String = "/project/oauth2/patreon"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Patreon = { response in
            return AppwriteModels.OAuth2Patreon.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Paypal configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - secretKey: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Paypal
    ///
    open func updateOAuth2Paypal(
        clientId: String? = nil,
        secretKey: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Paypal {
        let apiPath: String = "/project/oauth2/paypal"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "secretKey": secretKey,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Paypal = { response in
            return AppwriteModels.OAuth2Paypal.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 PaypalSandbox configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - secretKey: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Paypal
    ///
    open func updateOAuth2PaypalSandbox(
        clientId: String? = nil,
        secretKey: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Paypal {
        let apiPath: String = "/project/oauth2/paypalSandbox"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "secretKey": secretKey,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Paypal = { response in
            return AppwriteModels.OAuth2Paypal.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Podio configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Podio
    ///
    open func updateOAuth2Podio(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Podio {
        let apiPath: String = "/project/oauth2/podio"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Podio = { response in
            return AppwriteModels.OAuth2Podio.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Railway configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Railway
    ///
    open func updateOAuth2Railway(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Railway {
        let apiPath: String = "/project/oauth2/railway"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Railway = { response in
            return AppwriteModels.OAuth2Railway.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Reddit configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Reddit
    ///
    open func updateOAuth2Reddit(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Reddit {
        let apiPath: String = "/project/oauth2/reddit"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Reddit = { response in
            return AppwriteModels.OAuth2Reddit.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Resend configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Resend
    ///
    open func updateOAuth2Resend(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Resend {
        let apiPath: String = "/project/oauth2/resend"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Resend = { response in
            return AppwriteModels.OAuth2Resend.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Roblox configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Roblox
    ///
    open func updateOAuth2Roblox(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Roblox {
        let apiPath: String = "/project/oauth2/roblox"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Roblox = { response in
            return AppwriteModels.OAuth2Roblox.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Salesforce configuration.
    ///
    /// - Parameters:
    ///   - customerKey: String (optional)
    ///   - customerSecret: String (optional)
    ///   - enabled: Bool (optional)
    ///   - prompt: [AppwriteEnums.ProjectOAuth2SalesforcePrompt] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Salesforce
    ///
    open func updateOAuth2Salesforce(
        customerKey: String? = nil,
        customerSecret: String? = nil,
        enabled: Bool? = nil,
        prompt: [AppwriteEnums.ProjectOAuth2SalesforcePrompt]? = nil
    ) async throws -> AppwriteModels.OAuth2Salesforce {
        let apiPath: String = "/project/oauth2/salesforce"

        let apiParams: [String: Any?] = [
            "customerKey": customerKey,
            "customerSecret": customerSecret,
            "enabled": enabled,
            "prompt": prompt?.map { $0.rawValue },
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Salesforce = { response in
            return AppwriteModels.OAuth2Salesforce.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Slack configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Slack
    ///
    open func updateOAuth2Slack(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Slack {
        let apiPath: String = "/project/oauth2/slack"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Slack = { response in
            return AppwriteModels.OAuth2Slack.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Spotify configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Spotify
    ///
    open func updateOAuth2Spotify(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Spotify {
        let apiPath: String = "/project/oauth2/spotify"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Spotify = { response in
            return AppwriteModels.OAuth2Spotify.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Strava configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Strava
    ///
    open func updateOAuth2Strava(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Strava {
        let apiPath: String = "/project/oauth2/strava"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Strava = { response in
            return AppwriteModels.OAuth2Strava.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Stripe configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - apiSecretKey: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Stripe
    ///
    open func updateOAuth2Stripe(
        clientId: String? = nil,
        apiSecretKey: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Stripe {
        let apiPath: String = "/project/oauth2/stripe"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "apiSecretKey": apiSecretKey,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Stripe = { response in
            return AppwriteModels.OAuth2Stripe.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Supabase configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Supabase
    ///
    open func updateOAuth2Supabase(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Supabase {
        let apiPath: String = "/project/oauth2/supabase"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Supabase = { response in
            return AppwriteModels.OAuth2Supabase.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 TikTok configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2TikTok
    ///
    open func updateOAuth2TikTok(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2TikTok {
        let apiPath: String = "/project/oauth2/tiktok"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2TikTok = { response in
            return AppwriteModels.OAuth2TikTok.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Tradeshift configuration.
    ///
    /// - Parameters:
    ///   - oauth2ClientId: String (optional)
    ///   - oauth2ClientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Tradeshift
    ///
    open func updateOAuth2Tradeshift(
        oauth2ClientId: String? = nil,
        oauth2ClientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Tradeshift {
        let apiPath: String = "/project/oauth2/tradeshift"

        let apiParams: [String: Any?] = [
            "oauth2ClientId": oauth2ClientId,
            "oauth2ClientSecret": oauth2ClientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Tradeshift = { response in
            return AppwriteModels.OAuth2Tradeshift.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Tradeshift Sandbox configuration.
    ///
    /// - Parameters:
    ///   - oauth2ClientId: String (optional)
    ///   - oauth2ClientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Tradeshift
    ///
    open func updateOAuth2TradeshiftSandbox(
        oauth2ClientId: String? = nil,
        oauth2ClientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Tradeshift {
        let apiPath: String = "/project/oauth2/tradeshiftBox"

        let apiParams: [String: Any?] = [
            "oauth2ClientId": oauth2ClientId,
            "oauth2ClientSecret": oauth2ClientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Tradeshift = { response in
            return AppwriteModels.OAuth2Tradeshift.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Twitch configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Twitch
    ///
    open func updateOAuth2Twitch(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Twitch {
        let apiPath: String = "/project/oauth2/twitch"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Twitch = { response in
            return AppwriteModels.OAuth2Twitch.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Vercel configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Vercel
    ///
    open func updateOAuth2Vercel(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Vercel {
        let apiPath: String = "/project/oauth2/vercel"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Vercel = { response in
            return AppwriteModels.OAuth2Vercel.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Vipps MobilePay configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Vipps
    ///
    open func updateOAuth2Vipps(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Vipps {
        let apiPath: String = "/project/oauth2/vipps"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Vipps = { response in
            return AppwriteModels.OAuth2Vipps.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Vipps MobilePay Sandbox configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Vipps
    ///
    open func updateOAuth2VippsSandbox(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Vipps {
        let apiPath: String = "/project/oauth2/vippsSandbox"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Vipps = { response in
            return AppwriteModels.OAuth2Vipps.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 VK configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2VK
    ///
    open func updateOAuth2VK(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2VK {
        let apiPath: String = "/project/oauth2/vk"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2VK = { response in
            return AppwriteModels.OAuth2VK.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Webflow configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Webflow
    ///
    open func updateOAuth2Webflow(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Webflow {
        let apiPath: String = "/project/oauth2/webflow"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Webflow = { response in
            return AppwriteModels.OAuth2Webflow.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 WordPress configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2WordPress
    ///
    open func updateOAuth2WordPress(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2WordPress {
        let apiPath: String = "/project/oauth2/wordpress"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2WordPress = { response in
            return AppwriteModels.OAuth2WordPress.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 WorkOS configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2WorkOS
    ///
    open func updateOAuth2WorkOS(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2WorkOS {
        let apiPath: String = "/project/oauth2/workos"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2WorkOS = { response in
            return AppwriteModels.OAuth2WorkOS.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 X configuration.
    ///
    /// - Parameters:
    ///   - customerKey: String (optional)
    ///   - secretKey: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2X
    ///
    open func updateOAuth2X(
        customerKey: String? = nil,
        secretKey: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2X {
        let apiPath: String = "/project/oauth2/x"

        let apiParams: [String: Any?] = [
            "customerKey": customerKey,
            "secretKey": secretKey,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2X = { response in
            return AppwriteModels.OAuth2X.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Yahoo configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Yahoo
    ///
    open func updateOAuth2Yahoo(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Yahoo {
        let apiPath: String = "/project/oauth2/yahoo"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Yahoo = { response in
            return AppwriteModels.OAuth2Yahoo.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Yandex configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Yandex
    ///
    open func updateOAuth2Yandex(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Yandex {
        let apiPath: String = "/project/oauth2/yandex"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Yandex = { response in
            return AppwriteModels.OAuth2Yandex.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Zoho configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    ///   - prompt: [AppwriteEnums.ProjectOAuth2ZohoPrompt] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Zoho
    ///
    open func updateOAuth2Zoho(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil,
        prompt: [AppwriteEnums.ProjectOAuth2ZohoPrompt]? = nil
    ) async throws -> AppwriteModels.OAuth2Zoho {
        let apiPath: String = "/project/oauth2/zoho"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
            "prompt": prompt?.map { $0.rawValue },
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Zoho = { response in
            return AppwriteModels.OAuth2Zoho.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update the project OAuth2 Zoom configuration.
    ///
    /// - Parameters:
    ///   - clientId: String (optional)
    ///   - clientSecret: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.OAuth2Zoom
    ///
    open func updateOAuth2Zoom(
        clientId: String? = nil,
        clientSecret: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.OAuth2Zoom {
        let apiPath: String = "/project/oauth2/zoom"

        let apiParams: [String: Any?] = [
            "clientId": clientId,
            "clientSecret": clientSecret,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.OAuth2Zoom = { response in
            return AppwriteModels.OAuth2Zoom.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get a single OAuth2 provider configuration. Credential fields (client
    /// secret, p8 file, key/team IDs) are write-only and always returned empty.
    ///
    /// - Parameters:
    ///   - providerId: AppwriteEnums.ProjectOAuthProviderId
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func getOAuth2Provider(
        providerId: AppwriteEnums.ProjectOAuthProviderId
    ) async throws -> Any {
        let apiPath: String = "/project/oauth2/{providerId}"
            .replacingOccurrences(of: "{providerId}", with: try Client.encodePath(providerId.rawValue))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> Any = { response in
            guard let responseMap = response as? [String: Any] else {
                throw AppwriteError(message: "Expected object response when hydrating a response model")
            }
            if String(describing: responseMap["$id"] ?? "") == "github" {
                return AppwriteModels.OAuth2Github.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "discord" {
                return AppwriteModels.OAuth2Discord.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "figma" {
                return AppwriteModels.OAuth2Figma.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "dropbox" {
                return AppwriteModels.OAuth2Dropbox.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "dailymotion" {
                return AppwriteModels.OAuth2Dailymotion.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "bitbucket" {
                return AppwriteModels.OAuth2Bitbucket.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "bitly" {
                return AppwriteModels.OAuth2Bitly.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "box" {
                return AppwriteModels.OAuth2Box.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "autodesk" {
                return AppwriteModels.OAuth2Autodesk.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "google" {
                return AppwriteModels.OAuth2Google.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "zoom" {
                return AppwriteModels.OAuth2Zoom.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "zoho" {
                return AppwriteModels.OAuth2Zoho.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "yandex" {
                return AppwriteModels.OAuth2Yandex.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "x" {
                return AppwriteModels.OAuth2X.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "wordpress" {
                return AppwriteModels.OAuth2WordPress.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "webflow" {
                return AppwriteModels.OAuth2Webflow.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "twitch" {
                return AppwriteModels.OAuth2Twitch.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "stripe" {
                return AppwriteModels.OAuth2Stripe.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "spotify" {
                return AppwriteModels.OAuth2Spotify.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "slack" {
                return AppwriteModels.OAuth2Slack.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "podio" {
                return AppwriteModels.OAuth2Podio.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "notion" {
                return AppwriteModels.OAuth2Notion.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "salesforce" {
                return AppwriteModels.OAuth2Salesforce.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "yahoo" {
                return AppwriteModels.OAuth2Yahoo.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "huggingface" {
                return AppwriteModels.OAuth2HuggingFace.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "instagram" {
                return AppwriteModels.OAuth2Instagram.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "patreon" {
                return AppwriteModels.OAuth2Patreon.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "strava" {
                return AppwriteModels.OAuth2Strava.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "vk" {
                return AppwriteModels.OAuth2VK.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "netlify" {
                return AppwriteModels.OAuth2Netlify.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "clerk" {
                return AppwriteModels.OAuth2Clerk.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "supabase" {
                return AppwriteModels.OAuth2Supabase.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "railway" {
                return AppwriteModels.OAuth2Railway.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "reddit" {
                return AppwriteModels.OAuth2Reddit.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "vercel" {
                return AppwriteModels.OAuth2Vercel.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "atlassian" {
                return AppwriteModels.OAuth2Atlassian.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "line" {
                return AppwriteModels.OAuth2Line.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "linear" {
                return AppwriteModels.OAuth2Linear.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "roblox" {
                return AppwriteModels.OAuth2Roblox.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "workos" {
                return AppwriteModels.OAuth2WorkOS.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "resend" {
                return AppwriteModels.OAuth2Resend.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "bird" {
                return AppwriteModels.OAuth2Bird.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "cloudflare" {
                return AppwriteModels.OAuth2Cloudflare.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "linkedin" {
                return AppwriteModels.OAuth2Linkedin.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "disqus" {
                return AppwriteModels.OAuth2Disqus.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "amazon" {
                return AppwriteModels.OAuth2Amazon.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "etsy" {
                return AppwriteModels.OAuth2Etsy.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "facebook" {
                return AppwriteModels.OAuth2Facebook.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "tradeshift" {
                return AppwriteModels.OAuth2Tradeshift.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "tradeshiftBox" {
                return AppwriteModels.OAuth2Tradeshift.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "paypal" {
                return AppwriteModels.OAuth2Paypal.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "paypalSandbox" {
                return AppwriteModels.OAuth2Paypal.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "gitlab" {
                return AppwriteModels.OAuth2Gitlab.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "authentik" {
                return AppwriteModels.OAuth2Authentik.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "auth0" {
                return AppwriteModels.OAuth2Auth0.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "fusionauth" {
                return AppwriteModels.OAuth2FusionAuth.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "keycloak" {
                return AppwriteModels.OAuth2Keycloak.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "oidc" {
                return AppwriteModels.OAuth2Oidc.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "apple" {
                return AppwriteModels.OAuth2Apple.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "okta" {
                return AppwriteModels.OAuth2Okta.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "kick" {
                return AppwriteModels.OAuth2Kick.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "microsoft" {
                return AppwriteModels.OAuth2Microsoft.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "tiktok" {
                return AppwriteModels.OAuth2TikTok.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "kakao" {
                return AppwriteModels.OAuth2Kakao.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "naver" {
                return AppwriteModels.OAuth2Naver.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "vipps" {
                return AppwriteModels.OAuth2Vipps.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "vippsSandbox" {
                return AppwriteModels.OAuth2Vipps.from(map: responseMap)
            }
            throw AppwriteError(message: "Unable to match response to any expected response model")
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete all passwords in the project, forcing every user to reset their
    /// password. Any password set before this request stops working for email and
    /// password sign-in immediately: signing in returns a
    /// `user_password_reset_required` error until the user sets a new password
    /// through password recovery, or until a new password is set for them with the
    /// Users API. Existing sessions are not affected; call the delete sessions
    /// endpoint to sign users out as well. Users without a password and API keys
    /// are not affected by this action.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deletePasswords() async throws -> Any {
        let apiPath: String = "/project/passwords"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// List the platforms and their configurations for the current project. A
    /// platform ID missing from this list may still be in use by another project.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PlatformList
    ///
    open func listPlatforms(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.PlatformList {
        let apiPath: String = "/project/platforms"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PlatformList = { response in
            return AppwriteModels.PlatformList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Create a new Android platform for your project. Use this endpoint to
    /// register a new Android platform where your users will run your application
    /// which will interact with the Appwrite API.
    ///
    /// - Parameters:
    ///   - platformId: String
    ///   - name: String
    ///   - applicationId: String
    ///   - fingerprints: [String] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PlatformAndroid
    ///
    open func createAndroidPlatform(
        platformId: String,
        name: String,
        applicationId: String,
        fingerprints: [String]? = nil
    ) async throws -> AppwriteModels.PlatformAndroid {
        let apiPath: String = "/project/platforms/android"

        let apiParams: [String: Any?] = [
            "platformId": platformId,
            "name": name,
            "applicationId": applicationId,
            "fingerprints": fingerprints,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PlatformAndroid = { response in
            return AppwriteModels.PlatformAndroid.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update an Android platform by its unique ID. Use this endpoint to update
    /// the platform's name, application ID or signing certificate fingerprints.
    ///
    /// - Parameters:
    ///   - platformId: String
    ///   - name: String
    ///   - applicationId: String
    ///   - fingerprints: [String] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PlatformAndroid
    ///
    open func updateAndroidPlatform(
        platformId: String,
        name: String,
        applicationId: String,
        fingerprints: [String]? = nil
    ) async throws -> AppwriteModels.PlatformAndroid {
        if platformId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"platformId\"")
        }

        let apiPath: String = "/project/platforms/android/{platformId}"
            .replacingOccurrences(of: "{platformId}", with: try Client.encodePath(platformId))

        let apiParams: [String: Any?] = [
            "name": name,
            "applicationId": applicationId,
            "fingerprints": fingerprints,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PlatformAndroid = { response in
            return AppwriteModels.PlatformAndroid.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Create a new Apple platform for your project. Use this endpoint to register
    /// a new Apple platform where your users will run your application which will
    /// interact with the Appwrite API.
    ///
    /// - Parameters:
    ///   - platformId: String
    ///   - name: String
    ///   - bundleIdentifier: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PlatformApple
    ///
    open func createApplePlatform(
        platformId: String,
        name: String,
        bundleIdentifier: String
    ) async throws -> AppwriteModels.PlatformApple {
        let apiPath: String = "/project/platforms/apple"

        let apiParams: [String: Any?] = [
            "platformId": platformId,
            "name": name,
            "bundleIdentifier": bundleIdentifier,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PlatformApple = { response in
            return AppwriteModels.PlatformApple.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update an Apple platform by its unique ID. Use this endpoint to update the
    /// platform's name or bundle identifier.
    ///
    /// - Parameters:
    ///   - platformId: String
    ///   - name: String
    ///   - bundleIdentifier: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PlatformApple
    ///
    open func updateApplePlatform(
        platformId: String,
        name: String,
        bundleIdentifier: String
    ) async throws -> AppwriteModels.PlatformApple {
        if platformId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"platformId\"")
        }

        let apiPath: String = "/project/platforms/apple/{platformId}"
            .replacingOccurrences(of: "{platformId}", with: try Client.encodePath(platformId))

        let apiParams: [String: Any?] = [
            "name": name,
            "bundleIdentifier": bundleIdentifier,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PlatformApple = { response in
            return AppwriteModels.PlatformApple.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Create a new Linux platform for your project. Use this endpoint to register
    /// a new Linux platform where your users will run your application which will
    /// interact with the Appwrite API.
    ///
    /// - Parameters:
    ///   - platformId: String
    ///   - name: String
    ///   - packageName: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PlatformLinux
    ///
    open func createLinuxPlatform(
        platformId: String,
        name: String,
        packageName: String
    ) async throws -> AppwriteModels.PlatformLinux {
        let apiPath: String = "/project/platforms/linux"

        let apiParams: [String: Any?] = [
            "platformId": platformId,
            "name": name,
            "packageName": packageName,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PlatformLinux = { response in
            return AppwriteModels.PlatformLinux.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update a Linux platform by its unique ID. Use this endpoint to update the
    /// platform's name or package name.
    ///
    /// - Parameters:
    ///   - platformId: String
    ///   - name: String
    ///   - packageName: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PlatformLinux
    ///
    open func updateLinuxPlatform(
        platformId: String,
        name: String,
        packageName: String
    ) async throws -> AppwriteModels.PlatformLinux {
        if platformId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"platformId\"")
        }

        let apiPath: String = "/project/platforms/linux/{platformId}"
            .replacingOccurrences(of: "{platformId}", with: try Client.encodePath(platformId))

        let apiParams: [String: Any?] = [
            "name": name,
            "packageName": packageName,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PlatformLinux = { response in
            return AppwriteModels.PlatformLinux.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Create a new web platform for your project. Use this endpoint to register a
    /// new platform where your users will run your application which will interact
    /// with the Appwrite API.
    ///
    /// - Parameters:
    ///   - platformId: String
    ///   - name: String
    ///   - hostname: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PlatformWeb
    ///
    open func createWebPlatform(
        platformId: String,
        name: String,
        hostname: String
    ) async throws -> AppwriteModels.PlatformWeb {
        let apiPath: String = "/project/platforms/web"

        let apiParams: [String: Any?] = [
            "platformId": platformId,
            "name": name,
            "hostname": hostname,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PlatformWeb = { response in
            return AppwriteModels.PlatformWeb.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update a web platform by its unique ID. Use this endpoint to update the
    /// platform's name or hostname.
    ///
    /// - Parameters:
    ///   - platformId: String
    ///   - name: String
    ///   - hostname: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PlatformWeb
    ///
    open func updateWebPlatform(
        platformId: String,
        name: String,
        hostname: String
    ) async throws -> AppwriteModels.PlatformWeb {
        if platformId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"platformId\"")
        }

        let apiPath: String = "/project/platforms/web/{platformId}"
            .replacingOccurrences(of: "{platformId}", with: try Client.encodePath(platformId))

        let apiParams: [String: Any?] = [
            "name": name,
            "hostname": hostname,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PlatformWeb = { response in
            return AppwriteModels.PlatformWeb.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Create a new Windows platform for your project. Use this endpoint to
    /// register a new Windows platform where your users will run your application
    /// which will interact with the Appwrite API.
    ///
    /// - Parameters:
    ///   - platformId: String
    ///   - name: String
    ///   - packageIdentifierName: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PlatformWindows
    ///
    open func createWindowsPlatform(
        platformId: String,
        name: String,
        packageIdentifierName: String
    ) async throws -> AppwriteModels.PlatformWindows {
        let apiPath: String = "/project/platforms/windows"

        let apiParams: [String: Any?] = [
            "platformId": platformId,
            "name": name,
            "packageIdentifierName": packageIdentifierName,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PlatformWindows = { response in
            return AppwriteModels.PlatformWindows.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update a Windows platform by its unique ID. Use this endpoint to update the
    /// platform's name or package identifier name.
    ///
    /// - Parameters:
    ///   - platformId: String
    ///   - name: String
    ///   - packageIdentifierName: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PlatformWindows
    ///
    open func updateWindowsPlatform(
        platformId: String,
        name: String,
        packageIdentifierName: String
    ) async throws -> AppwriteModels.PlatformWindows {
        if platformId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"platformId\"")
        }

        let apiPath: String = "/project/platforms/windows/{platformId}"
            .replacingOccurrences(of: "{platformId}", with: try Client.encodePath(platformId))

        let apiParams: [String: Any?] = [
            "name": name,
            "packageIdentifierName": packageIdentifierName,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PlatformWindows = { response in
            return AppwriteModels.PlatformWindows.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get a platform by its unique ID. This endpoint returns the platform's
    /// details, including its name, type, and key configurations.
    ///
    /// - Parameters:
    ///   - platformId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func getPlatform(
        platformId: String
    ) async throws -> Any {
        if platformId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"platformId\"")
        }

        let apiPath: String = "/project/platforms/{platformId}"
            .replacingOccurrences(of: "{platformId}", with: try Client.encodePath(platformId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> Any = { response in
            guard let responseMap = response as? [String: Any] else {
                throw AppwriteError(message: "Expected object response when hydrating a response model")
            }
            if String(describing: responseMap["type"] ?? "") == "web" {
                return AppwriteModels.PlatformWeb.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "apple" {
                return AppwriteModels.PlatformApple.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "android" {
                return AppwriteModels.PlatformAndroid.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "windows" {
                return AppwriteModels.PlatformWindows.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "linux" {
                return AppwriteModels.PlatformLinux.from(map: responseMap)
            }
            throw AppwriteError(message: "Unable to match response to any expected response model")
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete a platform by its unique ID. This endpoint removes the platform and
    /// all its configurations from the project.
    ///
    /// - Parameters:
    ///   - platformId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deletePlatform(
        platformId: String
    ) async throws -> Any {
        if platformId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"platformId\"")
        }

        let apiPath: String = "/project/platforms/{platformId}"
            .replacingOccurrences(of: "{platformId}", with: try Client.encodePath(platformId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Get a list of all project policies and their current configuration.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PolicyList
    ///
    open func listPolicies(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.PolicyList {
        let apiPath: String = "/project/policies"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PolicyList = { response in
            return AppwriteModels.PolicyList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update whether account devices are enabled for the project. When enabled, a
    /// browser can create an account device that holds multiple sessions and
    /// switch between them. When disabled, account devices can no longer be
    /// created, so each browser is limited to a single active session.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateAccountDevicesPolicy<T>(
        enabled: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/account-devices"

        let apiParams: [String: Any?] = [
            "enabled": enabled
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update whether account devices are enabled for the project. When enabled, a
    /// browser can create an account device that holds multiple sessions and
    /// switch between them. When disabled, account devices can no longer be
    /// created, so each browser is limited to a single active session.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateAccountDevicesPolicy(
        enabled: Bool
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateAccountDevicesPolicy(
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Configures if aliased emails such as subaddresses and emails with suffixes
    /// are denied during new users sign-ups and email updates.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateDenyAliasedEmailPolicy<T>(
        enabled: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/deny-aliased-email"

        let apiParams: [String: Any?] = [
            "enabled": enabled
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Configures if aliased emails such as subaddresses and emails with suffixes
    /// are denied during new users sign-ups and email updates.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateDenyAliasedEmailPolicy(
        enabled: Bool
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateDenyAliasedEmailPolicy(
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Configures if only corporate email addresses (non-free and non-disposable
    /// domains) are allowed during new user sign-ups and email updates.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateDenyCorporateEmailPolicy<T>(
        enabled: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/deny-corporate-email"

        let apiParams: [String: Any?] = [
            "enabled": enabled
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Configures if only corporate email addresses (non-free and non-disposable
    /// domains) are allowed during new user sign-ups and email updates.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateDenyCorporateEmailPolicy(
        enabled: Bool
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateDenyCorporateEmailPolicy(
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Configures if disposable emails from known temporary domains are denied
    /// during new users sign-ups and email updates.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateDenyDisposableEmailPolicy<T>(
        enabled: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/deny-disposable-email"

        let apiParams: [String: Any?] = [
            "enabled": enabled
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Configures if disposable emails from known temporary domains are denied
    /// during new users sign-ups and email updates.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateDenyDisposableEmailPolicy(
        enabled: Bool
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateDenyDisposableEmailPolicy(
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Configures if emails from free providers such as Gmail or Yahoo are denied
    /// during new users sign-ups and email updates.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateDenyFreeEmailPolicy<T>(
        enabled: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/deny-free-email"

        let apiParams: [String: Any?] = [
            "enabled": enabled
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Configures if emails from free providers such as Gmail or Yahoo are denied
    /// during new users sign-ups and email updates.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateDenyFreeEmailPolicy(
        enabled: Bool
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateDenyFreeEmailPolicy(
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Configures if guests, connections without a signed-in user, may subscribe
    /// to realtime channels. When enabled, a guest can still connect and sign in
    /// over the connection, but cannot subscribe until it does.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateDenyRealtimeGuestsPolicy<T>(
        enabled: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/deny-realtime-guests"

        let apiParams: [String: Any?] = [
            "enabled": enabled
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Configures if guests, connections without a signed-in user, may subscribe
    /// to realtime channels. When enabled, a guest can still connect and sign in
    /// over the connection, but cannot subscribe until it does.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateDenyRealtimeGuestsPolicy(
        enabled: Bool
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateDenyRealtimeGuestsPolicy(
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Updating this policy allows you to control if team members can see other
    /// members information. When enabled, all team members can see ID, name,
    /// email, phone number, and MFA status of other members..
    ///
    /// - Parameters:
    ///   - userId: Bool (optional)
    ///   - userEmail: Bool (optional)
    ///   - userPhone: Bool (optional)
    ///   - userName: Bool (optional)
    ///   - userMFA: Bool (optional)
    ///   - userAccessedAt: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateMembershipPrivacyPolicy<T>(
        userId: Bool? = nil,
        userEmail: Bool? = nil,
        userPhone: Bool? = nil,
        userName: Bool? = nil,
        userMFA: Bool? = nil,
        userAccessedAt: Bool? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/membership-privacy"

        let apiParams: [String: Any?] = [
            "userId": userId,
            "userEmail": userEmail,
            "userPhone": userPhone,
            "userName": userName,
            "userMFA": userMFA,
            "userAccessedAt": userAccessedAt,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Updating this policy allows you to control if team members can see other
    /// members information. When enabled, all team members can see ID, name,
    /// email, phone number, and MFA status of other members..
    ///
    /// - Parameters:
    ///   - userId: Bool (optional)
    ///   - userEmail: Bool (optional)
    ///   - userPhone: Bool (optional)
    ///   - userName: Bool (optional)
    ///   - userMFA: Bool (optional)
    ///   - userAccessedAt: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateMembershipPrivacyPolicy(
        userId: Bool? = nil,
        userEmail: Bool? = nil,
        userPhone: Bool? = nil,
        userName: Bool? = nil,
        userMFA: Bool? = nil,
        userAccessedAt: Bool? = nil
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateMembershipPrivacyPolicy(
            userId: userId,
            userEmail: userEmail,
            userPhone: userPhone,
            userName: userName,
            userMFA: userMFA,
            userAccessedAt: userAccessedAt,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Updating this policy allows you to control which factors users can use to
    /// complete an MFA challenge. Disabled factors cannot be used to create a
    /// challenge and are reported as unavailable when listing factors. The custom
    /// factor is disabled by default; enable it to deliver challenge codes through
    /// your own channel. Recovery codes always remain available as a fallback.
    ///
    /// - Parameters:
    ///   - totp: Bool (optional)
    ///   - email: Bool (optional)
    ///   - phone: Bool (optional)
    ///   - custom: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateMFAFactorsPolicy<T>(
        totp: Bool? = nil,
        email: Bool? = nil,
        phone: Bool? = nil,
        custom: Bool? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/mfa-factors"

        let apiParams: [String: Any?] = [
            "totp": totp,
            "email": email,
            "phone": phone,
            "custom": custom,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Updating this policy allows you to control which factors users can use to
    /// complete an MFA challenge. Disabled factors cannot be used to create a
    /// challenge and are reported as unavailable when listing factors. The custom
    /// factor is disabled by default; enable it to deliver challenge codes through
    /// your own channel. Recovery codes always remain available as a fallback.
    ///
    /// - Parameters:
    ///   - totp: Bool (optional)
    ///   - email: Bool (optional)
    ///   - phone: Bool (optional)
    ///   - custom: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateMFAFactorsPolicy(
        totp: Bool? = nil,
        email: Bool? = nil,
        phone: Bool? = nil,
        custom: Bool? = nil
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateMFAFactorsPolicy(
            totp: totp,
            email: email,
            phone: phone,
            custom: custom,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Set the relying party ID passkeys are bound to: the domain of your
    /// application. Passkeys work on the project's web platforms on that domain or
    /// its subdomains, and on the domain itself for Apple apps. A localhost web
    /// platform enables passkeys for local development without a relying party ID.
    /// The relying party ID cannot change while users have passkeys, and any
    /// change invalidates ceremonies in progress.
    ///
    /// - Parameters:
    ///   - rpId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasskeyPolicy<T>(
        rpId: String,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/passkey"

        let apiParams: [String: Any?] = [
            "rpId": rpId
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Set the relying party ID passkeys are bound to: the domain of your
    /// application. Passkeys work on the project's web platforms on that domain or
    /// its subdomains, and on the domain itself for Apple apps. A localhost web
    /// platform enables passkeys for local development without a relying party ID.
    /// The relying party ID cannot change while users have passkeys, and any
    /// change invalidates ceremonies in progress.
    ///
    /// - Parameters:
    ///   - rpId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasskeyPolicy(
        rpId: String
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updatePasskeyPolicy(
            rpId: rpId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Updating this policy allows you to control if new passwords are checked
    /// against most common passwords dictionary. When enabled, and user changes
    /// their password, password must not be contained in the dictionary.
    ///
    /// Custom denyList entries use case-sensitive equality and apply only while
    /// this policy is enabled. Omit denyList or pass null to preserve it, pass an
    /// array to replace it, or pass [] to clear it. Entries are stored without
    /// trimming or deduplication. Existing passwords remain valid for sign-in and
    /// password confirmation. The combined serialized project authentication
    /// configuration must fit within 16,384 characters, even when each list meets
    /// its entry limits.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    ///   - denyList: [String] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasswordDictionaryPolicy<T>(
        enabled: Bool,
        denyList: [String]? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/password-dictionary"

        let apiParams: [String: Any?] = [
            "enabled": enabled,
            "denyList": denyList,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Updating this policy allows you to control if new passwords are checked
    /// against most common passwords dictionary. When enabled, and user changes
    /// their password, password must not be contained in the dictionary.
    ///
    /// Custom denyList entries use case-sensitive equality and apply only while
    /// this policy is enabled. Omit denyList or pass null to preserve it, pass an
    /// array to replace it, or pass [] to clear it. Entries are stored without
    /// trimming or deduplication. Existing passwords remain valid for sign-in and
    /// password confirmation. The combined serialized project authentication
    /// configuration must fit within 16,384 characters, even when each list meets
    /// its entry limits.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    ///   - denyList: [String] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasswordDictionaryPolicy(
        enabled: Bool,
        denyList: [String]? = nil
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updatePasswordDictionaryPolicy(
            enabled: enabled,
            denyList: denyList,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Updates one of password strength policies. Based on total length
    /// configured, previous password hashes are stored, and users cannot choose a
    /// new password that is already stored in the passwird history list, when
    /// updating an user password, or setting new one through password recovery.
    ///
    /// Keep in mind, while password history policy is disabled, the history is not
    /// being stored. Enabling the policy will not have any history on existing
    /// users, and it will only start to collect and enforce the policy on password
    /// changes since the policy is enabled.
    ///
    /// - Parameters:
    ///   - total: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasswordHistoryPolicy<T>(
        total: Int? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/password-history"

        let apiParams: [String: Any?] = [
            "total": total
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Updates one of password strength policies. Based on total length
    /// configured, previous password hashes are stored, and users cannot choose a
    /// new password that is already stored in the passwird history list, when
    /// updating an user password, or setting new one through password recovery.
    ///
    /// Keep in mind, while password history policy is disabled, the history is not
    /// being stored. Enabling the policy will not have any history on existing
    /// users, and it will only start to collect and enforce the policy on password
    /// changes since the policy is enabled.
    ///
    /// - Parameters:
    ///   - total: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasswordHistoryPolicy(
        total: Int? = nil
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updatePasswordHistoryPolicy(
            total: total,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Updating this policy allows you to control if password strength is checked
    /// against personal data. When enabled, and user sets or changes their
    /// password, the password must not contain user ID, name, email or phone
    /// number.
    ///
    /// Custom denyList entries use case-insensitive substring matching and apply
    /// only while this policy is enabled. Omit denyList or pass null to preserve
    /// it, pass an array to replace it, or pass [] to clear it. Entries are stored
    /// without trimming or deduplication. Existing passwords remain valid for
    /// sign-in and password confirmation. The combined serialized project
    /// authentication configuration must fit within 16,384 characters, even when
    /// each list meets its entry limits.
    /// Password recovery also checks the recovered user profile, closing the
    /// previous gap in profile-based personal-data validation.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    ///   - denyList: [String] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasswordPersonalDataPolicy<T>(
        enabled: Bool,
        denyList: [String]? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/password-personal-data"

        let apiParams: [String: Any?] = [
            "enabled": enabled,
            "denyList": denyList,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Updating this policy allows you to control if password strength is checked
    /// against personal data. When enabled, and user sets or changes their
    /// password, the password must not contain user ID, name, email or phone
    /// number.
    ///
    /// Custom denyList entries use case-insensitive substring matching and apply
    /// only while this policy is enabled. Omit denyList or pass null to preserve
    /// it, pass an array to replace it, or pass [] to clear it. Entries are stored
    /// without trimming or deduplication. Existing passwords remain valid for
    /// sign-in and password confirmation. The combined serialized project
    /// authentication configuration must fit within 16,384 characters, even when
    /// each list meets its entry limits.
    /// Password recovery also checks the recovered user profile, closing the
    /// previous gap in profile-based personal-data validation.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    ///   - denyList: [String] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasswordPersonalDataPolicy(
        enabled: Bool,
        denyList: [String]? = nil
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updatePasswordPersonalDataPolicy(
            enabled: enabled,
            denyList: denyList,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Updating this policy allows you to control if passwords are checked against
    /// the Have I Been Pwned breach database. When enabled, every password a user
    /// signs up, signs in or resets with is checked and the result is recorded on
    /// the user as `passwordPwned`. On its own the policy only records. Enable
    /// `users` to reject a breached password when a user signs up or sets a new
    /// password, and `sessions` to refuse a sign-in with a breached password until
    /// it is reset. Only the first five characters of the password hash are ever
    /// shared with the service. Options left out keep their current value.
    ///
    /// - Parameters:
    ///   - enabled: Bool (optional)
    ///   - sessions: Bool (optional)
    ///   - users: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasswordPwnedPolicy<T>(
        enabled: Bool? = nil,
        sessions: Bool? = nil,
        users: Bool? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/password-pwned"

        let apiParams: [String: Any?] = [
            "enabled": enabled,
            "sessions": sessions,
            "users": users,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Updating this policy allows you to control if passwords are checked against
    /// the Have I Been Pwned breach database. When enabled, every password a user
    /// signs up, signs in or resets with is checked and the result is recorded on
    /// the user as `passwordPwned`. On its own the policy only records. Enable
    /// `users` to reject a breached password when a user signs up or sets a new
    /// password, and `sessions` to refuse a sign-in with a breached password until
    /// it is reset. Only the first five characters of the password hash are ever
    /// shared with the service. Options left out keep their current value.
    ///
    /// - Parameters:
    ///   - enabled: Bool (optional)
    ///   - sessions: Bool (optional)
    ///   - users: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasswordPwnedPolicy(
        enabled: Bool? = nil,
        sessions: Bool? = nil,
        users: Bool? = nil
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updatePasswordPwnedPolicy(
            enabled: enabled,
            sessions: sessions,
            users: users,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Require a password reset when an email/password sign-in uses a password
    /// older than the configured maximum age. Options left out keep their current
    /// value.
    ///
    /// - Parameters:
    ///   - enabled: Bool (optional)
    ///   - maxAge: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasswordRotationPolicy<T>(
        enabled: Bool? = nil,
        maxAge: Int? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/password-rotation"

        let apiParams: [String: Any?] = [
            "enabled": enabled,
            "maxAge": maxAge,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Require a password reset when an email/password sign-in uses a password
    /// older than the configured maximum age. Options left out keep their current
    /// value.
    ///
    /// - Parameters:
    ///   - enabled: Bool (optional)
    ///   - maxAge: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updatePasswordRotationPolicy(
        enabled: Bool? = nil,
        maxAge: Int? = nil
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updatePasswordRotationPolicy(
            enabled: enabled,
            maxAge: maxAge,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update the password strength requirements for users in the project.
    ///
    /// - Parameters:
    ///   - min: Int (optional)
    ///   - uppercase: Bool (optional)
    ///   - lowercase: Bool (optional)
    ///   - number: Bool (optional)
    ///   - symbols: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.PolicyPasswordStrength
    ///
    open func updatePasswordStrengthPolicy(
        min: Int? = nil,
        uppercase: Bool? = nil,
        lowercase: Bool? = nil,
        number: Bool? = nil,
        symbols: Bool? = nil
    ) async throws -> AppwriteModels.PolicyPasswordStrength {
        let apiPath: String = "/project/policies/password-strength"

        let apiParams: [String: Any?] = [
            "min": min,
            "uppercase": uppercase,
            "lowercase": lowercase,
            "number": number,
            "symbols": symbols,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.PolicyPasswordStrength = { response in
            return AppwriteModels.PolicyPasswordStrength.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Updating this policy allows you to control if email alert is sent upon
    /// session creation. When enabled, and user signs into their account, they
    /// will be sent an email notification. There is an exception, the first
    /// session after a new sign up does not trigger an alert, even if the policy
    /// is enabled.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateSessionAlertPolicy<T>(
        enabled: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/session-alert"

        let apiParams: [String: Any?] = [
            "enabled": enabled
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Updating this policy allows you to control if email alert is sent upon
    /// session creation. When enabled, and user signs into their account, they
    /// will be sent an email notification. There is an exception, the first
    /// session after a new sign up does not trigger an alert, even if the policy
    /// is enabled.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateSessionAlertPolicy(
        enabled: Bool
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateSessionAlertPolicy(
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update maximum duration how long sessions created within a project should
    /// stay active for.
    ///
    /// - Parameters:
    ///   - duration: Int
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateSessionDurationPolicy<T>(
        duration: Int,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/session-duration"

        let apiParams: [String: Any?] = [
            "duration": duration
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update maximum duration how long sessions created within a project should
    /// stay active for.
    ///
    /// - Parameters:
    ///   - duration: Int
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateSessionDurationPolicy(
        duration: Int
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateSessionDurationPolicy(
            duration: duration,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Updating this policy allows you to control if existing sessions should be
    /// invalidated when a password of a user is changed. When enabled, and user
    /// changes their password, they will be logged out of all their devices.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateSessionInvalidationPolicy<T>(
        enabled: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/session-invalidation"

        let apiParams: [String: Any?] = [
            "enabled": enabled
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Updating this policy allows you to control if existing sessions should be
    /// invalidated when a password of a user is changed. When enabled, and user
    /// changes their password, they will be logged out of all their devices.
    ///
    /// - Parameters:
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateSessionInvalidationPolicy(
        enabled: Bool
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateSessionInvalidationPolicy(
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update the maximum number of sessions allowed per user. When the limit is
    /// hit, the oldest session will be deleted to make room for new one.
    ///
    /// - Parameters:
    ///   - total: Int
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateSessionLimitPolicy<T>(
        total: Int,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/session-limit"

        let apiParams: [String: Any?] = [
            "total": total
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update the maximum number of sessions allowed per user. When the limit is
    /// hit, the oldest session will be deleted to make room for new one.
    ///
    /// - Parameters:
    ///   - total: Int
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateSessionLimitPolicy(
        total: Int
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateSessionLimitPolicy(
            total: total,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update the maximum number of users in the project. When the limit is hit or
    /// amount of existing users already exceeded the limit, all users remain
    /// active, but new user sign up will be prohibited.
    ///
    /// - Parameters:
    ///   - total: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateUserLimitPolicy<T>(
        total: Int? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/policies/user-limit"

        let apiParams: [String: Any?] = [
            "total": total
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update the maximum number of users in the project. When the limit is hit or
    /// amount of existing users already exceeded the limit, all users remain
    /// active, but new user sign up will be prohibited.
    ///
    /// - Parameters:
    ///   - total: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateUserLimitPolicy(
        total: Int? = nil
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateUserLimitPolicy(
            total: total,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Get a policy by its unique ID. This endpoint returns the current
    /// configuration for the requested project policy.
    ///
    /// - Parameters:
    ///   - policyId: AppwriteEnums.ProjectPolicyId
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func getPolicy(
        policyId: AppwriteEnums.ProjectPolicyId
    ) async throws -> Any {
        let apiPath: String = "/project/policies/{policyId}"
            .replacingOccurrences(of: "{policyId}", with: try Client.encodePath(policyId.rawValue))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> Any = { response in
            guard let responseMap = response as? [String: Any] else {
                throw AppwriteError(message: "Expected object response when hydrating a response model")
            }
            if String(describing: responseMap["$id"] ?? "") == "password-dictionary" {
                return AppwriteModels.PolicyPasswordDictionary.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "password-history" {
                return AppwriteModels.PolicyPasswordHistory.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "password-strength" {
                return AppwriteModels.PolicyPasswordStrength.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "password-personal-data" {
                return AppwriteModels.PolicyPasswordPersonalData.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "password-pwned" {
                return AppwriteModels.PolicyPasswordPwned.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "password-rotation" {
                return AppwriteModels.PolicyPasswordRotation.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "session-alert" {
                return AppwriteModels.PolicySessionAlert.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "session-duration" {
                return AppwriteModels.PolicySessionDuration.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "session-invalidation" {
                return AppwriteModels.PolicySessionInvalidation.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "session-limit" {
                return AppwriteModels.PolicySessionLimit.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "user-limit" {
                return AppwriteModels.PolicyUserLimit.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "membership-privacy" {
                return AppwriteModels.PolicyMembershipPrivacy.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "mfa-factors" {
                return AppwriteModels.PolicyMfaFactors.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "deny-aliased-email" {
                return AppwriteModels.PolicyDenyAliasedEmail.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "deny-disposable-email" {
                return AppwriteModels.PolicyDenyDisposableEmail.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "deny-free-email" {
                return AppwriteModels.PolicyDenyFreeEmail.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "deny-corporate-email" {
                return AppwriteModels.PolicyDenyCorporateEmail.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "deny-realtime-guests" {
                return AppwriteModels.PolicyDenyRealtimeGuests.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "passkey" {
                return AppwriteModels.PolicyPasskey.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "account-devices" {
                return AppwriteModels.PolicyAccountDevices.from(map: responseMap)
            }
            if String(describing: responseMap["$id"] ?? "") == "ai-data" {
                return AppwriteModels.PolicyAiData.from(map: responseMap)
            }
            throw AppwriteError(message: "Unable to match response to any expected response model")
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get the project preferences. Preferences are a key-value object stored on
    /// the project for anyone working on it.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Preferences<T>
    ///
    open func getPrefs<T>(
        nestedType: T.Type
    ) async throws -> AppwriteModels.Preferences<T> {
        let apiPath: String = "/project/prefs"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Preferences<T> = { response in
            return AppwriteModels.Preferences.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Get the project preferences. Preferences are a key-value object stored on
    /// the project for anyone working on it.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Preferences<T>
    ///
    open func getPrefs() async throws -> AppwriteModels.Preferences<[String: AnyCodable]> {
        return try await getPrefs(
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update the project preferences. The object you pass is stored as is and
    /// replaces any previous value. The maximum allowed prefs size is 64kB and
    /// throws an error if exceeded.
    ///
    /// - Parameters:
    ///   - prefs: Any
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Preferences<T>
    ///
    open func updatePrefs<T>(
        prefs: Any,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Preferences<T> {
        let apiPath: String = "/project/prefs"

        let apiParams: [String: Any?] = [
            "prefs": prefs
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Preferences<T> = { response in
            return AppwriteModels.Preferences.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update the project preferences. The object you pass is stored as is and
    /// replaces any previous value. The maximum allowed prefs size is 64kB and
    /// throws an error if exceeded.
    ///
    /// - Parameters:
    ///   - prefs: Any
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Preferences<T>
    ///
    open func updatePrefs(
        prefs: Any
    ) async throws -> AppwriteModels.Preferences<[String: AnyCodable]> {
        return try await updatePrefs(
            prefs: prefs,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update properties of a specific protocol. Use this endpoint to enable or
    /// disable a protocol in your project.
    ///
    /// - Parameters:
    ///   - protocolId: AppwriteEnums.ProjectProtocolId
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateProtocol<T>(
        protocolId: AppwriteEnums.ProjectProtocolId,
        enabled: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/protocols/{protocolId}"
            .replacingOccurrences(of: "{protocolId}", with: try Client.encodePath(protocolId.rawValue))

        let apiParams: [String: Any?] = [
            "enabled": enabled
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update properties of a specific protocol. Use this endpoint to enable or
    /// disable a protocol in your project.
    ///
    /// - Parameters:
    ///   - protocolId: AppwriteEnums.ProjectProtocolId
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateProtocol(
        protocolId: AppwriteEnums.ProjectProtocolId,
        enabled: Bool
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateProtocol(
            protocolId: protocolId,
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update properties of a specific service. Use this endpoint to enable or
    /// disable a service in your project.
    ///
    /// - Parameters:
    ///   - serviceId: AppwriteEnums.ProjectServiceId
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateService<T>(
        serviceId: AppwriteEnums.ProjectServiceId,
        enabled: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/services/{serviceId}"
            .replacingOccurrences(of: "{serviceId}", with: try Client.encodePath(serviceId.rawValue))

        let apiParams: [String: Any?] = [
            "enabled": enabled
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update properties of a specific service. Use this endpoint to enable or
    /// disable a service in your project.
    ///
    /// - Parameters:
    ///   - serviceId: AppwriteEnums.ProjectServiceId
    ///   - enabled: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateService(
        serviceId: AppwriteEnums.ProjectServiceId,
        enabled: Bool
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateService(
            serviceId: serviceId,
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Delete all sessions in the project. Any session created before this request
    /// will be invalidated immediately: users will be signed out of every active
    /// client (web, mobile, server SDKs, JWTs), and will be able to sign in again
    /// afterwards. API keys are not affected by this action.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteSessions() async throws -> Any {
        let apiPath: String = "/project/sessions"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Update the SMTP configuration for your project. Use this endpoint to
    /// configure your project's SMTP provider with your custom settings for
    /// sending transactional emails.
    ///
    /// - Parameters:
    ///   - host: String (optional)
    ///   - port: Int (optional)
    ///   - username: String (optional)
    ///   - password: String (optional)
    ///   - senderEmail: String (optional)
    ///   - senderName: String (optional)
    ///   - replyToEmail: String (optional)
    ///   - replyToName: String (optional)
    ///   - secure: AppwriteEnums.ProjectSMTPSecure (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateSMTP<T>(
        host: String? = nil,
        port: Int? = nil,
        username: String? = nil,
        password: String? = nil,
        senderEmail: String? = nil,
        senderName: String? = nil,
        replyToEmail: String? = nil,
        replyToName: String? = nil,
        secure: AppwriteEnums.ProjectSMTPSecure? = nil,
        enabled: Bool? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Project<T> {
        let apiPath: String = "/project/smtp"

        let apiParams: [String: Any?] = [
            "host": host,
            "port": port,
            "username": username,
            "password": password,
            "senderEmail": senderEmail,
            "senderName": senderName,
            "replyToEmail": replyToEmail,
            "replyToName": replyToName,
            "secure": secure?.rawValue,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Project<T> = { response in
            return AppwriteModels.Project.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Update the SMTP configuration for your project. Use this endpoint to
    /// configure your project's SMTP provider with your custom settings for
    /// sending transactional emails.
    ///
    /// - Parameters:
    ///   - host: String (optional)
    ///   - port: Int (optional)
    ///   - username: String (optional)
    ///   - password: String (optional)
    ///   - senderEmail: String (optional)
    ///   - senderName: String (optional)
    ///   - replyToEmail: String (optional)
    ///   - replyToName: String (optional)
    ///   - secure: AppwriteEnums.ProjectSMTPSecure (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Project<T>
    ///
    open func updateSMTP(
        host: String? = nil,
        port: Int? = nil,
        username: String? = nil,
        password: String? = nil,
        senderEmail: String? = nil,
        senderName: String? = nil,
        replyToEmail: String? = nil,
        replyToName: String? = nil,
        secure: AppwriteEnums.ProjectSMTPSecure? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.Project<[String: AnyCodable]> {
        return try await updateSMTP(
            host: host,
            port: port,
            username: username,
            password: password,
            senderEmail: senderEmail,
            senderName: senderName,
            replyToEmail: replyToEmail,
            replyToName: replyToName,
            secure: secure,
            enabled: enabled,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Send a test email to verify SMTP configuration.
    ///
    /// - Parameters:
    ///   - emails: [String]
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func createSMTPTest(
        emails: [String]
    ) async throws -> Any {
        let apiPath: String = "/project/smtp/tests"

        let apiParams: [String: Any?] = [
            "emails": emails
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Get a list of all custom email templates configured for the project. This
    /// endpoint returns an array of all configured email templates and their
    /// locales.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.EmailTemplateList
    ///
    open func listEmailTemplates(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.EmailTemplateList {
        let apiPath: String = "/project/templates/email"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.EmailTemplateList = { response in
            return AppwriteModels.EmailTemplateList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update a custom email template for the specified locale and type. Use this
    /// endpoint to modify the content of your email templates.
    ///
    /// - Parameters:
    ///   - templateId: AppwriteEnums.ProjectEmailTemplateId
    ///   - locale: AppwriteEnums.ProjectEmailTemplateLocale (optional)
    ///   - subject: String (optional)
    ///   - message: String (optional)
    ///   - senderName: String (optional)
    ///   - senderEmail: String (optional)
    ///   - replyToEmail: String (optional)
    ///   - replyToName: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.EmailTemplate
    ///
    open func updateEmailTemplate(
        templateId: AppwriteEnums.ProjectEmailTemplateId,
        locale: AppwriteEnums.ProjectEmailTemplateLocale? = nil,
        subject: String? = nil,
        message: String? = nil,
        senderName: String? = nil,
        senderEmail: String? = nil,
        replyToEmail: String? = nil,
        replyToName: String? = nil
    ) async throws -> AppwriteModels.EmailTemplate {
        let apiPath: String = "/project/templates/email"

        let apiParams: [String: Any?] = [
            "templateId": templateId.rawValue,
            "locale": locale?.rawValue,
            "subject": subject,
            "message": message,
            "senderName": senderName,
            "senderEmail": senderEmail,
            "replyToEmail": replyToEmail,
            "replyToName": replyToName,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.EmailTemplate = { response in
            return AppwriteModels.EmailTemplate.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get a custom email template for the specified locale and type. This
    /// endpoint returns the template content, subject, and other configuration
    /// details.
    ///
    /// - Parameters:
    ///   - templateId: AppwriteEnums.ProjectEmailTemplateId
    ///   - locale: AppwriteEnums.ProjectEmailTemplateLocale (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.EmailTemplate
    ///
    open func getEmailTemplate(
        templateId: AppwriteEnums.ProjectEmailTemplateId,
        locale: AppwriteEnums.ProjectEmailTemplateLocale? = nil
    ) async throws -> AppwriteModels.EmailTemplate {
        let apiPath: String = "/project/templates/email/{templateId}"
            .replacingOccurrences(of: "{templateId}", with: try Client.encodePath(templateId.rawValue))

        let apiParams: [String: Any?] = [
            "locale": locale?.rawValue
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.EmailTemplate = { response in
            return AppwriteModels.EmailTemplate.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get a list of all project environment variables.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.VariableList
    ///
    open func listVariables(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.VariableList {
        let apiPath: String = "/project/variables"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.VariableList = { response in
            return AppwriteModels.VariableList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Create a new project environment variable. These variables can be accessed
    /// by all functions and sites in the project.
    ///
    /// - Parameters:
    ///   - variableId: String
    ///   - key: String
    ///   - value: String
    ///   - secret: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Variable
    ///
    open func createVariable(
        variableId: String,
        key: String,
        value: String,
        secret: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.Variable {
        let apiPath: String = "/project/variables"

        let apiParams: [String: Any?] = [
            "variableId": variableId,
            "key": key,
            "value": value,
            "secret": secret,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Variable = { response in
            return AppwriteModels.Variable.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get a variable by its unique ID.
    ///
    /// - Parameters:
    ///   - variableId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Variable
    ///
    open func getVariable(
        variableId: String
    ) async throws -> AppwriteModels.Variable {
        if variableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"variableId\"")
        }

        let apiPath: String = "/project/variables/{variableId}"
            .replacingOccurrences(of: "{variableId}", with: try Client.encodePath(variableId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Variable = { response in
            return AppwriteModels.Variable.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update variable by its unique ID.
    ///
    /// - Parameters:
    ///   - variableId: String
    ///   - key: String (optional)
    ///   - value: String (optional)
    ///   - secret: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Variable
    ///
    open func updateVariable(
        variableId: String,
        key: String? = nil,
        value: String? = nil,
        secret: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.Variable {
        if variableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"variableId\"")
        }

        let apiPath: String = "/project/variables/{variableId}"
            .replacingOccurrences(of: "{variableId}", with: try Client.encodePath(variableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "value": value,
            "secret": secret,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Variable = { response in
            return AppwriteModels.Variable.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PUT",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete a variable by its unique ID.
    ///
    /// - Parameters:
    ///   - variableId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteVariable(
        variableId: String
    ) async throws -> Any {
        if variableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"variableId\"")
        }

        let apiPath: String = "/project/variables/{variableId}"
            .replacingOccurrences(of: "{variableId}", with: try Client.encodePath(variableId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Get a list of video profiles in the current project (`GET
    /// /v1/project/videos/profiles`). Every profile is returned regardless of
    /// codec. Filter with `queries`, for example `Query.equal('codec', ['h264'])`
    /// for one encode ladder, or on `name`, `width`, `height`, `videoBitRate` and
    /// `audioBitRate`. Search with `Query.search()` on the `search` attribute.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.VideoProfileList
    ///
    open func listVideoProfiles(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.VideoProfileList {
        let apiPath: String = "/project/videos/profiles"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.VideoProfileList = { response in
            return AppwriteModels.VideoProfileList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Create a video profile (`POST /v1/project/videos/profiles`) describing an
    /// encoding target: output dimensions, video/audio bitrates, and encode codec.
    /// Only codecs enabled on this instance are accepted; the default is `h264`. A
    /// disabled codec is rejected. Creating a profile with the same width, height,
    /// bitrates, and codec fails with `video_profile_already_exists`. Bitrates are
    /// in bits per second and must be multiples of 1000. Renditions are encoded
    /// against a profile.
    ///
    /// - Parameters:
    ///   - profileId: String
    ///   - name: String
    ///   - videoBitRate: Int
    ///   - audioBitRate: Int
    ///   - width: Int
    ///   - height: Int
    ///   - codec: AppwriteEnums.VideoCodecId (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.VideoProfile
    ///
    open func createVideoProfile(
        profileId: String,
        name: String,
        videoBitRate: Int,
        audioBitRate: Int,
        width: Int,
        height: Int,
        codec: AppwriteEnums.VideoCodecId? = nil
    ) async throws -> AppwriteModels.VideoProfile {
        let apiPath: String = "/project/videos/profiles"

        let apiParams: [String: Any?] = [
            "profileId": profileId,
            "name": name,
            "videoBitRate": videoBitRate,
            "audioBitRate": audioBitRate,
            "width": width,
            "height": height,
            "codec": codec?.rawValue,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.VideoProfile = { response in
            return AppwriteModels.VideoProfile.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "POST",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Get a video profile by its unique ID (`GET
    /// /v1/project/videos/profiles/:profileId`).
    ///
    /// - Parameters:
    ///   - profileId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.VideoProfile
    ///
    open func getVideoProfile(
        profileId: String
    ) async throws -> AppwriteModels.VideoProfile {
        if profileId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"profileId\"")
        }

        let apiPath: String = "/project/videos/profiles/{profileId}"
            .replacingOccurrences(of: "{profileId}", with: try Client.encodePath(profileId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.VideoProfile = { response in
            return AppwriteModels.VideoProfile.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Update a video profile by its unique ID (`PATCH
    /// /v1/project/videos/profiles/:profileId`). Existing renditions are not
    /// re-encoded. Changing the profile onto the same width, height, bitrates, and
    /// codec as another profile fails with `video_profile_already_exists`.
    ///
    /// - Parameters:
    ///   - profileId: String
    ///   - name: String (optional)
    ///   - videoBitRate: Int (optional)
    ///   - audioBitRate: Int (optional)
    ///   - width: Int (optional)
    ///   - height: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.VideoProfile
    ///
    open func updateVideoProfile(
        profileId: String,
        name: String? = nil,
        videoBitRate: Int? = nil,
        audioBitRate: Int? = nil,
        width: Int? = nil,
        height: Int? = nil
    ) async throws -> AppwriteModels.VideoProfile {
        if profileId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"profileId\"")
        }

        let apiPath: String = "/project/videos/profiles/{profileId}"
            .replacingOccurrences(of: "{profileId}", with: try Client.encodePath(profileId))

        let apiParams: [String: Any?] = [
            "name": name,
            "videoBitRate": videoBitRate,
            "audioBitRate": audioBitRate,
            "width": width,
            "height": height,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.VideoProfile = { response in
            return AppwriteModels.VideoProfile.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
    ///
    /// Delete a video profile by its unique ID (`DELETE
    /// /v1/project/videos/profiles/:profileId`). Renditions already encoded
    /// against it are left in place.
    ///
    /// - Parameters:
    ///   - profileId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteVideoProfile(
        profileId: String
    ) async throws -> Any {
        if profileId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"profileId\"")
        }

        let apiPath: String = "/project/videos/profiles/{profileId}"
            .replacingOccurrences(of: "{profileId}", with: try Client.encodePath(profileId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
}
