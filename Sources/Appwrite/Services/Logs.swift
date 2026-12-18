import AppwriteEnums
import AppwriteModels
import AsyncHTTPClient
import Foundation
import JSONCodable
import NIO

/// The Logs service allows you to read the log lines your functions and sites write to stdout and stderr.
open class Logs: Service {

    ///
    /// List the log lines a resource wrote to stdout and stderr, newest first.
    /// Leave out resourceType and resourceId to list every resource in the
    /// project. Each row is stamped with the region that served it. Results are
    /// limited to your plan's log retention.
    ///
    /// - Parameters:
    ///   - resourceType: String (optional)
    ///   - resourceId: String (optional)
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RuntimeLogList
    ///
    open func list(
        resourceType: String? = nil,
        resourceId: String? = nil,
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.RuntimeLogList {
        let apiPath: String = "/logs"

        let apiParams: [String: Any?] = [
            "resourceType": resourceType,
            "resourceId": resourceId,
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.RuntimeLogList = { response in
            return AppwriteModels.RuntimeLogList.from(map: response as! [String: Any])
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
    /// Get a log line by its unique ID. The log must belong to the given resource
    /// and fall within your plan's log retention.
    ///
    /// - Parameters:
    ///   - logId: String
    ///   - resourceType: String
    ///   - resourceId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RuntimeLog
    ///
    open func get(
        logId: String,
        resourceType: String,
        resourceId: String
    ) async throws -> AppwriteModels.RuntimeLog {
        if logId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"logId\"")
        }

        let apiPath: String = "/logs/{logId}"
            .replacingOccurrences(of: "{logId}", with: try Client.encodePath(logId))

        let apiParams: [String: Any?] = [
            "resourceType": resourceType,
            "resourceId": resourceId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.RuntimeLog = { response in
            return AppwriteModels.RuntimeLog.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }
}
