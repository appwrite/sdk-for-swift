import AppwriteEnums
import AppwriteModels
import AsyncHTTPClient
import Foundation
import JSONCodable
import NIO

/// The Proxy Service allows you to configure actions for your domains beyond DNS configuration.
open class Proxy: Service {

    ///
    /// Create a new CDN cache invalidation for a domain. Executes a hard purge of
    /// cached content.
    ///
    /// Depending on type, the invalidation purges a single cache tag, a single URL
    /// path, or all cached content for the domain.
    ///
    /// Domains that route to a function do not support cache invalidation.
    ///
    /// - Parameters:
    ///   - domain: String
    ///   - type: AppwriteEnums.InvalidationType
    ///   - reference: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyInvalidation
    ///
    open func createInvalidation(
        domain: String,
        type: AppwriteEnums.InvalidationType,
        reference: String? = nil
    ) async throws -> AppwriteModels.ProxyInvalidation {
        let apiPath: String = "/proxy/invalidations"

        let apiParams: [String: Any?] = [
            "domain": domain,
            "type": type.rawValue,
            "reference": reference,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyInvalidation = { response in
            return AppwriteModels.ProxyInvalidation.from(map: response as! [String: Any])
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
    /// Get a list of all the proxy rules. You can use the query params to filter
    /// your results.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyRuleList
    ///
    open func listRules(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.ProxyRuleList {
        let apiPath: String = "/proxy/rules"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyRuleList = { response in
            return AppwriteModels.ProxyRuleList.from(map: response as! [String: Any])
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
    /// Create a new proxy rule for serving Appwrite's API on custom domain.
    ///
    /// Rule ID is automatically generated as MD5 hash of a rule domain for
    /// performance purposes.
    ///
    /// - Parameters:
    ///   - domain: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyRule
    ///
    open func createAPIRule(
        domain: String
    ) async throws -> AppwriteModels.ProxyRule {
        let apiPath: String = "/proxy/rules/api"

        let apiParams: [String: Any?] = [
            "domain": domain
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyRule = { response in
            return AppwriteModels.ProxyRule.from(map: response as! [String: Any])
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
    /// Create a new proxy rule for executing Appwrite Function on custom domain.
    ///
    /// Rule ID is automatically generated as MD5 hash of a rule domain for
    /// performance purposes.
    ///
    /// - Parameters:
    ///   - domain: String
    ///   - functionId: String
    ///   - branch: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyRule
    ///
    open func createFunctionRule(
        domain: String,
        functionId: String,
        branch: String? = nil
    ) async throws -> AppwriteModels.ProxyRule {
        let apiPath: String = "/proxy/rules/function"

        let apiParams: [String: Any?] = [
            "domain": domain,
            "functionId": functionId,
            "branch": branch,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyRule = { response in
            return AppwriteModels.ProxyRule.from(map: response as! [String: Any])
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
    /// Create a new proxy rule for to redirect from custom domain to another
    /// domain.
    ///
    /// Rule ID is automatically generated as MD5 hash of a rule domain for
    /// performance purposes.
    ///
    /// - Parameters:
    ///   - domain: String
    ///   - url: String
    ///   - statusCode: AppwriteEnums.StatusCode
    ///   - resourceId: String
    ///   - resourceType: AppwriteEnums.ProxyResourceType
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyRule
    ///
    open func createRedirectRule(
        domain: String,
        url: String,
        statusCode: AppwriteEnums.StatusCode,
        resourceId: String,
        resourceType: AppwriteEnums.ProxyResourceType
    ) async throws -> AppwriteModels.ProxyRule {
        let apiPath: String = "/proxy/rules/redirect"

        let apiParams: [String: Any?] = [
            "domain": domain,
            "url": url,
            "statusCode": statusCode.rawValue,
            "resourceId": resourceId,
            "resourceType": resourceType.rawValue,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyRule = { response in
            return AppwriteModels.ProxyRule.from(map: response as! [String: Any])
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
    /// Create a new proxy rule for serving Appwrite Site on custom domain.
    ///
    /// Rule ID is automatically generated as MD5 hash of a rule domain for
    /// performance purposes.
    ///
    /// - Parameters:
    ///   - domain: String
    ///   - siteId: String
    ///   - branch: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyRule
    ///
    open func createSiteRule(
        domain: String,
        siteId: String,
        branch: String? = nil
    ) async throws -> AppwriteModels.ProxyRule {
        let apiPath: String = "/proxy/rules/site"

        let apiParams: [String: Any?] = [
            "domain": domain,
            "siteId": siteId,
            "branch": branch,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyRule = { response in
            return AppwriteModels.ProxyRule.from(map: response as! [String: Any])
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
    /// Create an SMTP ingress rule that asynchronously executes an Appwrite
    /// Function for incoming email.
    ///
    /// - Parameters:
    ///   - domain: String
    ///   - functionId: String
    ///   - branch: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyRule
    ///
    open func createSMTPRule(
        domain: String,
        functionId: String,
        branch: String? = nil
    ) async throws -> AppwriteModels.ProxyRule {
        let apiPath: String = "/proxy/rules/smtp"

        let apiParams: [String: Any?] = [
            "domain": domain,
            "functionId": functionId,
            "branch": branch,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyRule = { response in
            return AppwriteModels.ProxyRule.from(map: response as! [String: Any])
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
    /// Get a proxy rule by its unique ID.
    ///
    /// - Parameters:
    ///   - ruleId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyRule
    ///
    open func getRule(
        ruleId: String
    ) async throws -> AppwriteModels.ProxyRule {
        if ruleId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"ruleId\"")
        }

        let apiPath: String = "/proxy/rules/{ruleId}"
            .replacingOccurrences(of: "{ruleId}", with: try Client.encodePath(ruleId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyRule = { response in
            return AppwriteModels.ProxyRule.from(map: response as! [String: Any])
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
    /// Delete a proxy rule by its unique ID.
    ///
    /// - Parameters:
    ///   - ruleId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteRule(
        ruleId: String
    ) async throws -> Any {
        if ruleId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"ruleId\"")
        }

        let apiPath: String = "/proxy/rules/{ruleId}"
            .replacingOccurrences(of: "{ruleId}", with: try Client.encodePath(ruleId))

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
    /// Update the function and VCS branch a function proxy rule executes. The rule
    /// domain cannot be changed.
    ///
    /// - Parameters:
    ///   - ruleId: String
    ///   - functionId: String
    ///   - branch: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyRule
    ///
    open func updateFunctionRule(
        ruleId: String,
        functionId: String,
        branch: String? = nil
    ) async throws -> AppwriteModels.ProxyRule {
        if ruleId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"ruleId\"")
        }

        let apiPath: String = "/proxy/rules/{ruleId}/function"
            .replacingOccurrences(of: "{ruleId}", with: try Client.encodePath(ruleId))

        let apiParams: [String: Any?] = [
            "functionId": functionId,
            "branch": branch,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyRule = { response in
            return AppwriteModels.ProxyRule.from(map: response as! [String: Any])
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
    /// Update the target URL, status code and parent resource of a redirect proxy
    /// rule. The rule domain cannot be changed.
    ///
    /// - Parameters:
    ///   - ruleId: String
    ///   - url: String
    ///   - statusCode: AppwriteEnums.StatusCode
    ///   - resourceId: String
    ///   - resourceType: AppwriteEnums.ProxyResourceType
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyRule
    ///
    open func updateRedirectRule(
        ruleId: String,
        url: String,
        statusCode: AppwriteEnums.StatusCode,
        resourceId: String,
        resourceType: AppwriteEnums.ProxyResourceType
    ) async throws -> AppwriteModels.ProxyRule {
        if ruleId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"ruleId\"")
        }

        let apiPath: String = "/proxy/rules/{ruleId}/redirect"
            .replacingOccurrences(of: "{ruleId}", with: try Client.encodePath(ruleId))

        let apiParams: [String: Any?] = [
            "url": url,
            "statusCode": statusCode.rawValue,
            "resourceId": resourceId,
            "resourceType": resourceType.rawValue,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyRule = { response in
            return AppwriteModels.ProxyRule.from(map: response as! [String: Any])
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
    /// Update the site and VCS branch a site proxy rule serves. The rule domain
    /// cannot be changed.
    ///
    /// - Parameters:
    ///   - ruleId: String
    ///   - siteId: String
    ///   - branch: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyRule
    ///
    open func updateSiteRule(
        ruleId: String,
        siteId: String,
        branch: String? = nil
    ) async throws -> AppwriteModels.ProxyRule {
        if ruleId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"ruleId\"")
        }

        let apiPath: String = "/proxy/rules/{ruleId}/site"
            .replacingOccurrences(of: "{ruleId}", with: try Client.encodePath(ruleId))

        let apiParams: [String: Any?] = [
            "siteId": siteId,
            "branch": branch,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyRule = { response in
            return AppwriteModels.ProxyRule.from(map: response as! [String: Any])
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
    /// If not succeeded yet, retry verification process of a proxy rule domain.
    /// This endpoint triggers domain verification by checking DNS records. If
    /// verification is successful, a TLS certificate will be automatically
    /// provisioned for the domain asynchronously in the background. A verified
    /// rule whose certificate renewal failed or is blocked, or whose certificate
    /// expired, is checked the same way, and its certificate renewed in the
    /// background.
    ///
    /// A domain may also be assigned to a project with a TXT record at
    /// `_appwrite.<domain>` holding the project ID. The record is optional until
    /// another project tries to add the domain: from then on, an unverified rule
    /// verifies only once the record holds this project's ID, as listed in the
    /// rule's records. A domain assigned to another project never verifies here,
    /// and publishing the record lets this project claim a domain another one
    /// holds.
    ///
    /// - Parameters:
    ///   - ruleId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ProxyRule
    ///
    open func updateRuleStatus(
        ruleId: String
    ) async throws -> AppwriteModels.ProxyRule {
        if ruleId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"ruleId\"")
        }

        let apiPath: String = "/proxy/rules/{ruleId}/status"
            .replacingOccurrences(of: "{ruleId}", with: try Client.encodePath(ruleId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ProxyRule = { response in
            return AppwriteModels.ProxyRule.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "PATCH",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
}
