import AppwriteEnums
import AppwriteModels
import AsyncHTTPClient
import Foundation
import JSONCodable
import NIO

/// The Teams service allows you to group users of your project and to enable them to share read and write access to your project resources
open class Teams: Service {

    ///
    /// Get a list of all the teams in which the current user is a member. You can
    /// use the parameters to filter your results.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - search: String (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.TeamList<T>
    ///
    open func list<T>(
        queries: [String]? = nil,
        search: String? = nil,
        total: Bool? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.TeamList<T> {
        let apiPath: String = "/teams"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "search": search,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.TeamList<T> = { response in
            return AppwriteModels.TeamList.from(map: response as! [String: Any])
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
    /// Get a list of all the teams in which the current user is a member. You can
    /// use the parameters to filter your results.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - search: String (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.TeamList<T>
    ///
    open func list(
        queries: [String]? = nil,
        search: String? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.TeamList<[String: AnyCodable]> {
        return try await list(
            queries: queries,
            search: search,
            total: total,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Create a new team. The user who creates the team will automatically be
    /// assigned as the owner of the team. Only the users with the owner role can
    /// invite new members, add new owners and delete or update the team.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - name: String
    ///   - roles: [String] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Team<T>
    ///
    open func create<T>(
        teamId: String,
        name: String,
        roles: [String]? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Team<T> {
        let apiPath: String = "/teams"

        let apiParams: [String: Any?] = [
            "teamId": teamId,
            "name": name,
            "roles": roles,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Team<T> = { response in
            return AppwriteModels.Team.from(map: response as! [String: Any])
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
    /// Create a new team. The user who creates the team will automatically be
    /// assigned as the owner of the team. Only the users with the owner role can
    /// invite new members, add new owners and delete or update the team.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - name: String
    ///   - roles: [String] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Team<T>
    ///
    open func create(
        teamId: String,
        name: String,
        roles: [String]? = nil
    ) async throws -> AppwriteModels.Team<[String: AnyCodable]> {
        return try await create(
            teamId: teamId,
            name: name,
            roles: roles,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Get a team by its ID. All team members have read access for this resource.
    ///
    /// - Parameters:
    ///   - teamId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Team<T>
    ///
    open func get<T>(
        teamId: String,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Team<T> {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Team<T> = { response in
            return AppwriteModels.Team.from(map: response as! [String: Any])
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
    /// Get a team by its ID. All team members have read access for this resource.
    ///
    /// - Parameters:
    ///   - teamId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Team<T>
    ///
    open func get(
        teamId: String
    ) async throws -> AppwriteModels.Team<[String: AnyCodable]> {
        return try await get(
            teamId: teamId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update the team's name by its unique ID.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - name: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Team<T>
    ///
    open func updateName<T>(
        teamId: String,
        name: String,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Team<T> {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

        let apiParams: [String: Any?] = [
            "name": name
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Team<T> = { response in
            return AppwriteModels.Team.from(map: response as! [String: Any])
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
    /// Update the team's name by its unique ID.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - name: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Team<T>
    ///
    open func updateName(
        teamId: String,
        name: String
    ) async throws -> AppwriteModels.Team<[String: AnyCodable]> {
        return try await updateName(
            teamId: teamId,
            name: name,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Delete a team using its ID. Only team members with the owner role can
    /// delete the team.
    ///
    /// - Parameters:
    ///   - teamId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func delete(
        teamId: String
    ) async throws -> Any {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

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
    /// List app installations on a team. Any team member can read installations.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.AppInstallationList
    ///
    open func listInstallations(
        teamId: String,
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.AppInstallationList {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}/installations"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.AppInstallationList = { response in
            return AppwriteModels.AppInstallationList.from(map: response as! [String: Any])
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
    /// Install an app on a team. When authenticated as a user, only team members
    /// with the owner role can install apps. Requests using an API key or in admin
    /// mode can install apps on any team. The installation is granted the scopes
    /// the app currently requests.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - appId: String
    ///   - authorizationDetails: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.AppInstallation
    ///
    open func createInstallation(
        teamId: String,
        appId: String,
        authorizationDetails: String? = nil
    ) async throws -> AppwriteModels.AppInstallation {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}/installations"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

        let apiParams: [String: Any?] = [
            "appId": appId,
            "authorizationDetails": authorizationDetails,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.AppInstallation = { response in
            return AppwriteModels.AppInstallation.from(map: response as! [String: Any])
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
    /// Get an app installation on a team by its unique ID. Any team member can
    /// read installations.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - installationId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.AppInstallation
    ///
    open func getInstallation(
        teamId: String,
        installationId: String
    ) async throws -> AppwriteModels.AppInstallation {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if installationId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"installationId\"")
        }

        let apiPath: String = "/teams/{teamId}/installations/{installationId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{installationId}", with: try Client.encodePath(installationId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.AppInstallation = { response in
            return AppwriteModels.AppInstallation.from(map: response as! [String: Any])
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
    /// Update an app installation on a team. Only team members with the owner role
    /// can update installations. The installation's granted scopes are refreshed
    /// to the scopes the app currently requests; previously issued installation
    /// access tokens are revoked.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - installationId: String
    ///   - authorizationDetails: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.AppInstallation
    ///
    open func updateInstallation(
        teamId: String,
        installationId: String,
        authorizationDetails: String? = nil
    ) async throws -> AppwriteModels.AppInstallation {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if installationId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"installationId\"")
        }

        let apiPath: String = "/teams/{teamId}/installations/{installationId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{installationId}", with: try Client.encodePath(installationId))

        let apiParams: [String: Any?] = [
            "authorizationDetails": authorizationDetails
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.AppInstallation = { response in
            return AppwriteModels.AppInstallation.from(map: response as! [String: Any])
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
    /// Uninstall an app from a team by its installation ID. Only team members with
    /// the owner role can remove installations. Previously issued installation
    /// access tokens are revoked.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - installationId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteInstallation(
        teamId: String,
        installationId: String
    ) async throws -> Any {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if installationId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"installationId\"")
        }

        let apiPath: String = "/teams/{teamId}/installations/{installationId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{installationId}", with: try Client.encodePath(installationId))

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
    /// Use this endpoint to list a team's members using the team's ID. All team
    /// members have read access to this endpoint. Hide sensitive attributes from
    /// the response by toggling membership privacy in the Console.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - queries: [String] (optional)
    ///   - search: String (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.MembershipList
    ///
    open func listMemberships(
        teamId: String,
        queries: [String]? = nil,
        search: String? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.MembershipList {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}/memberships"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "search": search,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.MembershipList = { response in
            return AppwriteModels.MembershipList.from(map: response as! [String: Any])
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
    /// Invite a new member to join your team. Provide an ID for existing users, or
    /// invite unregistered users using an email or phone number. If initiated from
    /// a Client SDK, Appwrite will send an email or sms with a link to join the
    /// team to the invited user, and an account will be created for them if one
    /// doesn't exist. If initiated from a Server SDK, the new member will be added
    /// automatically to the team.
    ///
    /// You only need to provide one of a user ID, email, or phone number. Appwrite
    /// will prioritize accepting the user ID > email > phone number if you provide
    /// more than one of these parameters.
    ///
    /// Use the `url` parameter to redirect the user from the invitation email to
    /// your app. After the user is redirected, use the [Update Team Membership
    /// Status](https://appwrite.io/docs/references/cloud/client-web/teams#updateMembershipStatus)
    /// endpoint to allow the user to accept the invitation to the team.
    ///
    /// Please note that to avoid a [Redirect
    /// Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md)
    /// Appwrite will accept the only redirect URLs under the domains you have
    /// added as a platform on the Appwrite Console.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - roles: [String]
    ///   - email: String (optional)
    ///   - userId: String (optional)
    ///   - phone: String (optional)
    ///   - url: String (optional)
    ///   - name: String (optional)
    ///   - membershipId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Membership
    ///
    open func createMembership(
        teamId: String,
        roles: [String],
        email: String? = nil,
        userId: String? = nil,
        phone: String? = nil,
        url: String? = nil,
        name: String? = nil,
        membershipId: String? = nil
    ) async throws -> AppwriteModels.Membership {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}/memberships"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

        let apiParams: [String: Any?] = [
            "email": email,
            "userId": userId,
            "phone": phone,
            "roles": roles,
            "url": url,
            "name": name,
            "membershipId": membershipId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Membership = { response in
            return AppwriteModels.Membership.from(map: response as! [String: Any])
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
    /// Get a team member by the membership unique id. All team members have read
    /// access for this resource. Hide sensitive attributes from the response by
    /// toggling membership privacy in the Console.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - membershipId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Membership
    ///
    open func getMembership(
        teamId: String,
        membershipId: String
    ) async throws -> AppwriteModels.Membership {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if membershipId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"membershipId\"")
        }

        let apiPath: String = "/teams/{teamId}/memberships/{membershipId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{membershipId}", with: try Client.encodePath(membershipId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Membership = { response in
            return AppwriteModels.Membership.from(map: response as! [String: Any])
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
    /// Modify the roles of a team member. Only team members with the owner role
    /// have access to this endpoint. Learn more about [roles and
    /// permissions](https://appwrite.io/docs/permissions).
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - membershipId: String
    ///   - roles: [String]
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Membership
    ///
    open func updateMembership(
        teamId: String,
        membershipId: String,
        roles: [String]
    ) async throws -> AppwriteModels.Membership {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if membershipId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"membershipId\"")
        }

        let apiPath: String = "/teams/{teamId}/memberships/{membershipId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{membershipId}", with: try Client.encodePath(membershipId))

        let apiParams: [String: Any?] = [
            "roles": roles
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Membership = { response in
            return AppwriteModels.Membership.from(map: response as! [String: Any])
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
    /// This endpoint allows a user to leave a team or for a team owner to delete
    /// the membership of any other team member. You can also use this endpoint to
    /// delete a user membership even if it is not accepted.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - membershipId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteMembership(
        teamId: String,
        membershipId: String
    ) async throws -> Any {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if membershipId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"membershipId\"")
        }

        let apiPath: String = "/teams/{teamId}/memberships/{membershipId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{membershipId}", with: try Client.encodePath(membershipId))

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
    /// Use this endpoint to allow a user to accept an invitation to join a team
    /// after being redirected back to your app from the invitation email received
    /// by the user.
    ///
    /// If the request is successful, a session for the user is automatically
    /// created.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - membershipId: String
    ///   - userId: String
    ///   - secret: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Membership
    ///
    open func updateMembershipStatus(
        teamId: String,
        membershipId: String,
        userId: String,
        secret: String
    ) async throws -> AppwriteModels.Membership {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if membershipId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"membershipId\"")
        }

        let apiPath: String = "/teams/{teamId}/memberships/{membershipId}/status"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{membershipId}", with: try Client.encodePath(membershipId))

        let apiParams: [String: Any?] = [
            "userId": userId,
            "secret": secret,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Membership = { response in
            return AppwriteModels.Membership.from(map: response as! [String: Any])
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
    /// Get the team's shared preferences by its unique ID. If a preference doesn't
    /// need to be shared by all team members, prefer storing them in [user
    /// preferences](https://appwrite.io/docs/references/cloud/client-web/account#getPrefs).
    ///
    /// - Parameters:
    ///   - teamId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Preferences<T>
    ///
    open func getPrefs<T>(
        teamId: String,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Preferences<T> {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}/prefs"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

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
    /// Get the team's shared preferences by its unique ID. If a preference doesn't
    /// need to be shared by all team members, prefer storing them in [user
    /// preferences](https://appwrite.io/docs/references/cloud/client-web/account#getPrefs).
    ///
    /// - Parameters:
    ///   - teamId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Preferences<T>
    ///
    open func getPrefs(
        teamId: String
    ) async throws -> AppwriteModels.Preferences<[String: AnyCodable]> {
        return try await getPrefs(
            teamId: teamId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update the team's preferences by its unique ID. The object you pass is
    /// stored as is and replaces any previous value. The maximum allowed prefs
    /// size is 64kB and throws an error if exceeded.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - prefs: Any
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Preferences<T>
    ///
    open func updatePrefs<T>(
        teamId: String,
        prefs: Any,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Preferences<T> {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}/prefs"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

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
    /// Update the team's preferences by its unique ID. The object you pass is
    /// stored as is and replaces any previous value. The maximum allowed prefs
    /// size is 64kB and throws an error if exceeded.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - prefs: Any
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Preferences<T>
    ///
    open func updatePrefs(
        teamId: String,
        prefs: Any
    ) async throws -> AppwriteModels.Preferences<[String: AnyCodable]> {
        return try await updatePrefs(
            teamId: teamId,
            prefs: prefs,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// List the domains a team claimed for single sign-on, with their verification
    /// status and the TXT record that proves each one.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SsoDomainList
    ///
    open func listSSODomains(
        teamId: String,
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.SsoDomainList {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}/sso/domains"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SsoDomainList = { response in
            return AppwriteModels.SsoDomainList.from(map: response as! [String: Any])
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
    /// Claim a domain for the team's single sign-on. Prove the team owns it by
    /// adding the TXT record the response names (`recordName` holding
    /// `recordValue`), then verify it with `updateSSODomainStatus`. The team's
    /// identity providers sign in only emails on its verified domains.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - domain: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SsoDomain
    ///
    open func createSSODomain(
        teamId: String,
        domain: String
    ) async throws -> AppwriteModels.SsoDomain {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}/sso/domains"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

        let apiParams: [String: Any?] = [
            "domain": domain
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SsoDomain = { response in
            return AppwriteModels.SsoDomain.from(map: response as! [String: Any])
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
    /// Get one of a team's SSO domains, with its verification status and the TXT
    /// record that proves it.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - domainId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SsoDomain
    ///
    open func getSSODomain(
        teamId: String,
        domainId: String
    ) async throws -> AppwriteModels.SsoDomain {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if domainId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"domainId\"")
        }

        let apiPath: String = "/teams/{teamId}/sso/domains/{domainId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{domainId}", with: try Client.encodePath(domainId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SsoDomain = { response in
            return AppwriteModels.SsoDomain.from(map: response as! [String: Any])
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
    /// Release one of a team's SSO domains. The team's identity providers stop
    /// signing in emails on it; people who already joined stay members.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - domainId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteSSODomain(
        teamId: String,
        domainId: String
    ) async throws -> Any {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if domainId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"domainId\"")
        }

        let apiPath: String = "/teams/{teamId}/sso/domains/{domainId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{domainId}", with: try Client.encodePath(domainId))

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
    /// Verify a team's SSO domain: checks the TXT record the domain names
    /// (`recordName` holding `recordValue`), and marks the domain verified when it
    /// is there.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - domainId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SsoDomain
    ///
    open func updateSSODomainStatus(
        teamId: String,
        domainId: String
    ) async throws -> AppwriteModels.SsoDomain {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if domainId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"domainId\"")
        }

        let apiPath: String = "/teams/{teamId}/sso/domains/{domainId}/status"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{domainId}", with: try Client.encodePath(domainId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SsoDomain = { response in
            return AppwriteModels.SsoDomain.from(map: response as! [String: Any])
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
    /// List the team's identity providers for single sign-on. Client secrets are
    /// never returned.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SsoProviderList
    ///
    open func listSSOProviders(
        teamId: String,
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.SsoProviderList {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}/sso/providers"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SsoProviderList = { response in
            return AppwriteModels.SsoProviderList.from(map: response as! [String: Any])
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
    /// Connect an OpenID Connect identity provider to the team for single sign-on.
    /// People with an email on one of the team's verified SSO domains sign in
    /// through it and join the team with its roles. Pass the discovery URL; the
    /// authorization, token and user info URLs override what it publishes. Only
    /// team owners can connect identity providers.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - name: String
    ///   - roles: [String]
    ///   - clientId: String
    ///   - clientSecret: String
    ///   - wellKnownURL: String (optional)
    ///   - authorizationURL: String (optional)
    ///   - tokenURL: String (optional)
    ///   - userInfoURL: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SsoProvider
    ///
    open func createOidcSsoProvider(
        teamId: String,
        name: String,
        roles: [String],
        clientId: String,
        clientSecret: String,
        wellKnownURL: String? = nil,
        authorizationURL: String? = nil,
        tokenURL: String? = nil,
        userInfoURL: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.SsoProvider {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}/sso/providers/oidc"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

        let apiParams: [String: Any?] = [
            "name": name,
            "roles": roles,
            "clientId": clientId,
            "clientSecret": clientSecret,
            "wellKnownURL": wellKnownURL,
            "authorizationURL": authorizationURL,
            "tokenURL": tokenURL,
            "userInfoURL": userInfoURL,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SsoProvider = { response in
            return AppwriteModels.SsoProvider.from(map: response as! [String: Any])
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
    /// Update one of the team's OpenID Connect identity providers. Omit the client
    /// secret to keep the stored one. Only team owners can change identity
    /// providers.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - providerId: String
    ///   - name: String
    ///   - roles: [String]
    ///   - clientId: String
    ///   - clientSecret: String (optional)
    ///   - wellKnownURL: String (optional)
    ///   - authorizationURL: String (optional)
    ///   - tokenURL: String (optional)
    ///   - userInfoURL: String (optional)
    ///   - enabled: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SsoProvider
    ///
    open func updateOidcSsoProvider(
        teamId: String,
        providerId: String,
        name: String,
        roles: [String],
        clientId: String,
        clientSecret: String? = nil,
        wellKnownURL: String? = nil,
        authorizationURL: String? = nil,
        tokenURL: String? = nil,
        userInfoURL: String? = nil,
        enabled: Bool? = nil
    ) async throws -> AppwriteModels.SsoProvider {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if providerId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"providerId\"")
        }

        let apiPath: String = "/teams/{teamId}/sso/providers/oidc/{providerId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{providerId}", with: try Client.encodePath(providerId))

        let apiParams: [String: Any?] = [
            "name": name,
            "roles": roles,
            "clientId": clientId,
            "clientSecret": clientSecret,
            "wellKnownURL": wellKnownURL,
            "authorizationURL": authorizationURL,
            "tokenURL": tokenURL,
            "userInfoURL": userInfoURL,
            "enabled": enabled,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SsoProvider = { response in
            return AppwriteModels.SsoProvider.from(map: response as! [String: Any])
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
    /// Get one of the team's identity providers for single sign-on. The client
    /// secret is never returned.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - providerId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SsoProvider
    ///
    open func getSSOProvider(
        teamId: String,
        providerId: String
    ) async throws -> AppwriteModels.SsoProvider {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if providerId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"providerId\"")
        }

        let apiPath: String = "/teams/{teamId}/sso/providers/{providerId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{providerId}", with: try Client.encodePath(providerId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SsoProvider = { response in
            return AppwriteModels.SsoProvider.from(map: response as! [String: Any])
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
    /// Disconnect one of the team's identity providers. People who joined through
    /// it stay members.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - providerId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteSSOProvider(
        teamId: String,
        providerId: String
    ) async throws -> Any {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }
        if providerId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"providerId\"")
        }

        let apiPath: String = "/teams/{teamId}/sso/providers/{providerId}"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))
            .replacingOccurrences(of: "{providerId}", with: try Client.encodePath(providerId))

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
    /// Require single sign-on for a team, or stop requiring it. While required,
    /// members with an email on the team's verified domains can reach the team
    /// only on a session from single sign-on. Owners are never required: they can
    /// always sign in with any method, so a broken identity provider cannot lock
    /// the team out. Requiring it needs a verified domain and an enabled identity
    /// provider.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - required: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Team<T>
    ///
    open func updateSSORequired<T>(
        teamId: String,
        `required`: Bool,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Team<T> {
        if teamId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"teamId\"")
        }

        let apiPath: String = "/teams/{teamId}/sso/required"
            .replacingOccurrences(of: "{teamId}", with: try Client.encodePath(teamId))

        let apiParams: [String: Any?] = [
            "required": `required`
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Team<T> = { response in
            return AppwriteModels.Team.from(map: response as! [String: Any])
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
    /// Require single sign-on for a team, or stop requiring it. While required,
    /// members with an email on the team's verified domains can reach the team
    /// only on a session from single sign-on. Owners are never required: they can
    /// always sign in with any method, so a broken identity provider cannot lock
    /// the team out. Requiring it needs a verified domain and an enabled identity
    /// provider.
    ///
    /// - Parameters:
    ///   - teamId: String
    ///   - required: Bool
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Team<T>
    ///
    open func updateSSORequired(
        teamId: String,
        `required`: Bool
    ) async throws -> AppwriteModels.Team<[String: AnyCodable]> {
        return try await updateSSORequired(
            teamId: teamId,
            `required`: `required`,
            nestedType: [String: AnyCodable].self
        )
    }
}
