import AppwriteEnums
import AppwriteModels
import AsyncHTTPClient
import Foundation
import JSONCodable
import NIO

/// The TablesDB service allows you to create structured tables of columns, query and filter lists of rows
open class TablesDB: Service {

    ///
    /// Get a list of all databases from the current Appwrite project. You can use
    /// the search parameter to filter your results.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - search: String (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.DatabaseList
    ///
    open func list(
        queries: [String]? = nil,
        search: String? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.DatabaseList {
        let apiPath: String = "/tablesdb"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "search": search,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.DatabaseList = { response in
            return AppwriteModels.DatabaseList.from(map: response as! [String: Any])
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
    /// Create a new Database.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - name: String
    ///   - enabled: Bool (optional)
    ///   - description: String (optional)
    ///   - specification: String (optional)
    ///   - replicas: Int (optional)
    ///   - syncMode: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Database
    ///
    open func create(
        databaseId: String,
        name: String,
        enabled: Bool? = nil,
        description: String? = nil,
        specification: String? = nil,
        replicas: Int? = nil,
        syncMode: String? = nil
    ) async throws -> AppwriteModels.Database {
        let apiPath: String = "/tablesdb"

        let apiParams: [String: Any?] = [
            "databaseId": databaseId,
            "name": name,
            "enabled": enabled,
            "description": description,
            "specification": specification,
            "replicas": replicas,
            "syncMode": syncMode,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Database = { response in
            return AppwriteModels.Database.from(map: response as! [String: Any])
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
    /// List the dedicated database specifications available on the current plan.
    /// Each specification reports its resource limits, its own prices and overage
    /// rates, and whether it is enabled for the organization.
    ///
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.DedicatedDatabaseSpecificationList
    ///
    open func listSpecifications() async throws -> AppwriteModels.DedicatedDatabaseSpecificationList {
        let apiPath: String = "/tablesdb/specifications"

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.DedicatedDatabaseSpecificationList = { response in
            return AppwriteModels.DedicatedDatabaseSpecificationList.from(map: response as! [String: Any])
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
    /// List transactions across all databases.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.TransactionList
    ///
    open func listTransactions(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.TransactionList {
        let apiPath: String = "/tablesdb/transactions"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.TransactionList = { response in
            return AppwriteModels.TransactionList.from(map: response as! [String: Any])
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
    /// Create a new transaction.
    ///
    /// - Parameters:
    ///   - ttl: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Transaction
    ///
    open func createTransaction(
        ttl: Int? = nil
    ) async throws -> AppwriteModels.Transaction {
        let apiPath: String = "/tablesdb/transactions"

        let apiParams: [String: Any?] = [
            "ttl": ttl
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Transaction = { response in
            return AppwriteModels.Transaction.from(map: response as! [String: Any])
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
    /// Get a transaction by its unique ID.
    ///
    /// - Parameters:
    ///   - transactionId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Transaction
    ///
    open func getTransaction(
        transactionId: String
    ) async throws -> AppwriteModels.Transaction {
        if transactionId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"transactionId\"")
        }

        let apiPath: String = "/tablesdb/transactions/{transactionId}"
            .replacingOccurrences(of: "{transactionId}", with: try Client.encodePath(transactionId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Transaction = { response in
            return AppwriteModels.Transaction.from(map: response as! [String: Any])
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
    /// Update a transaction, to either commit or roll back its operations.
    ///
    /// - Parameters:
    ///   - transactionId: String
    ///   - commit: Bool (optional)
    ///   - rollback: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Transaction
    ///
    open func updateTransaction(
        transactionId: String,
        commit: Bool? = nil,
        rollback: Bool? = nil
    ) async throws -> AppwriteModels.Transaction {
        if transactionId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"transactionId\"")
        }

        let apiPath: String = "/tablesdb/transactions/{transactionId}"
            .replacingOccurrences(of: "{transactionId}", with: try Client.encodePath(transactionId))

        let apiParams: [String: Any?] = [
            "commit": commit,
            "rollback": rollback,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Transaction = { response in
            return AppwriteModels.Transaction.from(map: response as! [String: Any])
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
    /// Delete a transaction by its unique ID.
    ///
    /// - Parameters:
    ///   - transactionId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteTransaction(
        transactionId: String
    ) async throws -> Any {
        if transactionId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"transactionId\"")
        }

        let apiPath: String = "/tablesdb/transactions/{transactionId}"
            .replacingOccurrences(of: "{transactionId}", with: try Client.encodePath(transactionId))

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
    /// Create multiple operations in a single transaction.
    ///
    /// - Parameters:
    ///   - transactionId: String
    ///   - operations: [AnyCodable] (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Transaction
    ///
    open func createOperations(
        transactionId: String,
        operations: [AnyCodable]? = nil
    ) async throws -> AppwriteModels.Transaction {
        if transactionId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"transactionId\"")
        }

        let apiPath: String = "/tablesdb/transactions/{transactionId}/operations"
            .replacingOccurrences(of: "{transactionId}", with: try Client.encodePath(transactionId))

        let apiParams: [String: Any?] = [
            "operations": operations
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Transaction = { response in
            return AppwriteModels.Transaction.from(map: response as! [String: Any])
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
    /// Get a database by its unique ID. This endpoint response returns a JSON
    /// object with the database metadata.
    ///
    /// - Parameters:
    ///   - databaseId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Database
    ///
    open func get(
        databaseId: String
    ) async throws -> AppwriteModels.Database {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Database = { response in
            return AppwriteModels.Database.from(map: response as! [String: Any])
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
    /// Update a database by its unique ID.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - name: String (optional)
    ///   - enabled: Bool (optional)
    ///   - description: String (optional)
    ///   - specification: String (optional)
    ///   - replicas: Int (optional)
    ///   - syncMode: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Database
    ///
    open func update(
        databaseId: String,
        name: String? = nil,
        enabled: Bool? = nil,
        description: String? = nil,
        specification: String? = nil,
        replicas: Int? = nil,
        syncMode: String? = nil
    ) async throws -> AppwriteModels.Database {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))

        let apiParams: [String: Any?] = [
            "name": name,
            "enabled": enabled,
            "description": description,
            "specification": specification,
            "replicas": replicas,
            "syncMode": syncMode,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Database = { response in
            return AppwriteModels.Database.from(map: response as! [String: Any])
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
    /// Delete a database by its unique ID. Only API keys with with databases.write
    /// scope can delete a database.
    ///
    /// - Parameters:
    ///   - databaseId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func delete(
        databaseId: String
    ) async throws -> Any {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))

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
    /// Trigger a manual failover for a dedicated database with high availability
    /// enabled. Promotes a replica to primary. The failover runs asynchronously;
    /// poll the database document for status updates. A database left
    /// mid-operation also accepts this call as a repair once nothing is driving
    /// the operation it is stuck in. Repairing a failover that did not finish, a
    /// `failed` database, a stranded upgrade or migrate, or a stranded compute
    /// resize additionally requires `targetReplicaId` to name the member to
    /// promote, because the default target may be the member that operation
    /// already promoted.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - targetReplicaId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.DedicatedDatabase
    ///
    open func createFailover(
        databaseId: String,
        targetReplicaId: String? = nil
    ) async throws -> AppwriteModels.DedicatedDatabase {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/failovers"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))

        let apiParams: [String: Any?] = [
            "targetReplicaId": targetReplicaId
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.DedicatedDatabase = { response in
            return AppwriteModels.DedicatedDatabase.from(map: response as! [String: Any])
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
    /// List the dedicated migrations for a TablesDB database. A database has at
    /// most one in-flight migration.
    ///
    /// - Parameters:
    ///   - databaseId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.DatabaseMigrationList
    ///
    open func listMigrations(
        databaseId: String
    ) async throws -> AppwriteModels.DatabaseMigrationList {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/migrations"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.DatabaseMigrationList = { response in
            return AppwriteModels.DatabaseMigrationList.from(map: response as! [String: Any])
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
    /// Start migrating a serverless TablesDB database onto a dedicated MySQL
    /// compute. Data is copied to the target while the source stays live. Reads
    /// continue throughout. Row writes are held for up to a few seconds while
    /// routing switches to the dedicated compute and are never refused; a write
    /// the switch has not absorbed within that hold proceeds and is carried across
    /// to the dedicated compute. Schema changes (tables, columns, indexes) are
    /// refused from creation until the cutover completes, and resume once the
    /// migration is `soaking`.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - specification: String
    ///   - autoCutover: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.DatabaseMigration
    ///
    open func createMigration(
        databaseId: String,
        specification: String,
        autoCutover: Bool? = nil
    ) async throws -> AppwriteModels.DatabaseMigration {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/migrations"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))

        let apiParams: [String: Any?] = [
            "specification": specification,
            "autoCutover": autoCutover,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.DatabaseMigration = { response in
            return AppwriteModels.DatabaseMigration.from(map: response as! [String: Any])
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
    /// Get a single dedicated migration for a TablesDB database by its ID.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - migrationId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.DatabaseMigration
    ///
    open func getMigration(
        databaseId: String,
        migrationId: String
    ) async throws -> AppwriteModels.DatabaseMigration {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if migrationId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"migrationId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/migrations/{migrationId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{migrationId}", with: try Client.encodePath(migrationId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.DatabaseMigration = { response in
            return AppwriteModels.DatabaseMigration.from(map: response as! [String: Any])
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
    /// Abort an in-flight TablesDB dedicated migration. Only allowed before
    /// cutover; once the migration has cut over it cannot be aborted.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - migrationId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteMigration(
        databaseId: String,
        migrationId: String
    ) async throws -> Any {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if migrationId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"migrationId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/migrations/{migrationId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{migrationId}", with: try Client.encodePath(migrationId))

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
    /// Cut a verified TablesDB migration over to its dedicated compute. Only
    /// applies to a migration created with `autoCutover` disabled, which waits at
    /// `ready_to_cutover` until this is called. The routing flip happens shortly
    /// after this returns. Reads are unaffected; row writes are held for up to a
    /// few seconds while it lands and are never refused; a write the flip has not
    /// absorbed within that hold proceeds and is carried across to the dedicated
    /// compute. One call buys one attempt: a cutover that fails a check returns
    /// the migration to `verifying` and parks it again, so call this once more to
    /// retry.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - migrationId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.DatabaseMigration
    ///
    open func createCutover(
        databaseId: String,
        migrationId: String
    ) async throws -> AppwriteModels.DatabaseMigration {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if migrationId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"migrationId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/migrations/{migrationId}/cutovers"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{migrationId}", with: try Client.encodePath(migrationId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.DatabaseMigration = { response in
            return AppwriteModels.DatabaseMigration.from(map: response as! [String: Any])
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
    /// List the lifecycle operations recorded for a dedicated database, newest
    /// first. Every provision, update, restore, backup and replication action is
    /// recorded here with its outcome, including an attempt that was abandoned
    /// because another worker took over the database.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - status: String (optional)
    ///   - limit: Int (optional)
    ///   - offset: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.DedicatedDatabaseOperationList
    ///
    open func listOperations(
        databaseId: String,
        status: String? = nil,
        limit: Int? = nil,
        offset: Int? = nil
    ) async throws -> AppwriteModels.DedicatedDatabaseOperationList {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/operations"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))

        let apiParams: [String: Any?] = [
            "status": status,
            "limit": limit,
            "offset": offset,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.DedicatedDatabaseOperationList = { response in
            return AppwriteModels.DedicatedDatabaseOperationList.from(map: response as! [String: Any])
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
    /// Get high availability status for a dedicated database. Returns replica
    /// statuses, replication lag, and sync mode.
    ///
    /// - Parameters:
    ///   - databaseId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.DedicatedDatabaseReplicas
    ///
    open func getReplicas(
        databaseId: String
    ) async throws -> AppwriteModels.DedicatedDatabaseReplicas {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/replicas"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.DedicatedDatabaseReplicas = { response in
            return AppwriteModels.DedicatedDatabaseReplicas.from(map: response as! [String: Any])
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
    /// Get real-time health and status information for a dedicated database.
    /// Returns health status, readiness, uptime, connection info, replica status,
    /// and volume information.
    ///
    /// - Parameters:
    ///   - databaseId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.DatabaseStatus
    ///
    open func getStatus(
        databaseId: String
    ) async throws -> AppwriteModels.DatabaseStatus {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/status"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.DatabaseStatus = { response in
            return AppwriteModels.DatabaseStatus.from(map: response as! [String: Any])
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
    /// Get a list of all tables that belong to the provided databaseId. You can
    /// use the search parameter to filter your results.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - queries: [String] (optional)
    ///   - search: String (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.TableList
    ///
    open func listTables(
        databaseId: String,
        queries: [String]? = nil,
        search: String? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.TableList {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "search": search,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.TableList = { response in
            return AppwriteModels.TableList.from(map: response as! [String: Any])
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
    /// Create a new Table. Before using this route, you should create a new
    /// database resource using either a [server
    /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
    /// API or directly from your database console.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - name: String
    ///   - permissions: [String] (optional)
    ///   - rowSecurity: Bool (optional)
    ///   - enabled: Bool (optional)
    ///   - columns: [AnyCodable] (optional)
    ///   - indexes: [AnyCodable] (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Table
    ///
    open func createTable(
        databaseId: String,
        tableId: String,
        name: String,
        permissions: [String]? = nil,
        rowSecurity: Bool? = nil,
        enabled: Bool? = nil,
        columns: [AnyCodable]? = nil,
        indexes: [AnyCodable]? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.Table {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))

        let apiParams: [String: Any?] = [
            "tableId": tableId,
            "name": name,
            "permissions": permissions,
            "rowSecurity": rowSecurity,
            "enabled": enabled,
            "columns": columns,
            "indexes": indexes,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Table = { response in
            return AppwriteModels.Table.from(map: response as! [String: Any])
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
    /// Get a table by its unique ID. This endpoint response returns a JSON object
    /// with the table metadata.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Table
    ///
    open func getTable(
        databaseId: String,
        tableId: String
    ) async throws -> AppwriteModels.Table {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Table = { response in
            return AppwriteModels.Table.from(map: response as! [String: Any])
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
    /// Update a table by its unique ID.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - name: String (optional)
    ///   - permissions: [String] (optional)
    ///   - rowSecurity: Bool (optional)
    ///   - enabled: Bool (optional)
    ///   - purge: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Table
    ///
    open func updateTable(
        databaseId: String,
        tableId: String,
        name: String? = nil,
        permissions: [String]? = nil,
        rowSecurity: Bool? = nil,
        enabled: Bool? = nil,
        purge: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.Table {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "name": name,
            "permissions": permissions,
            "rowSecurity": rowSecurity,
            "enabled": enabled,
            "purge": purge,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Table = { response in
            return AppwriteModels.Table.from(map: response as! [String: Any])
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
    /// Delete a table by its unique ID. Only users with write permissions have
    /// access to delete this resource.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteTable(
        databaseId: String,
        tableId: String
    ) async throws -> Any {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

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
    /// List columns in the table.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnList
    ///
    open func listColumns(
        databaseId: String,
        tableId: String,
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.ColumnList {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnList = { response in
            return AppwriteModels.ColumnList.from(map: response as! [String: Any])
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
    /// Create a bigint column. Optionally, minimum and maximum values can be
    /// provided.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - min: Int (optional)
    ///   - max: Int (optional)
    ///   - default: Int (optional)
    ///   - array: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnBigint
    ///
    open func createBigIntColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        min: Int? = nil,
        max: Int? = nil,
        `default`: Int? = nil,
        array: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnBigint {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/bigint"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "min": min,
            "max": max,
            "default": `default`,
            "array": array,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnBigint = { response in
            return AppwriteModels.ColumnBigint.from(map: response as! [String: Any])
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
    /// Update a bigint column. Changing the `default` value will not update
    /// already existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: Int (optional)
    ///   - min: Int (optional)
    ///   - max: Int (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnBigint
    ///
    open func updateBigIntColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: Int? = nil,
        min: Int? = nil,
        max: Int? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnBigint {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/bigint/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "min": min,
            "max": max,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnBigint = { response in
            return AppwriteModels.ColumnBigint.from(map: response as! [String: Any])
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
    /// Create a boolean column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: Bool (optional)
    ///   - array: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnBoolean
    ///
    open func createBooleanColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: Bool? = nil,
        array: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnBoolean {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/boolean"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "default": `default`,
            "array": array,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnBoolean = { response in
            return AppwriteModels.ColumnBoolean.from(map: response as! [String: Any])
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
    /// Update a boolean column. Changing the `default` value will not update
    /// already existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: Bool (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnBoolean
    ///
    open func updateBooleanColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: Bool? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnBoolean {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/boolean/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnBoolean = { response in
            return AppwriteModels.ColumnBoolean.from(map: response as! [String: Any])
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
    /// Create a date time column according to the ISO 8601 standard.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - array: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnDatetime
    ///
    open func createDatetimeColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        array: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnDatetime {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/datetime"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "default": `default`,
            "array": array,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnDatetime = { response in
            return AppwriteModels.ColumnDatetime.from(map: response as! [String: Any])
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
    /// Update a date time column. Changing the `default` value will not update
    /// already existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnDatetime
    ///
    open func updateDatetimeColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnDatetime {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/datetime/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnDatetime = { response in
            return AppwriteModels.ColumnDatetime.from(map: response as! [String: Any])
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
    /// Create an email column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - array: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnEmail
    ///
    open func createEmailColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        array: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnEmail {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/email"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "default": `default`,
            "array": array,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnEmail = { response in
            return AppwriteModels.ColumnEmail.from(map: response as! [String: Any])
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
    /// Update an email column. Changing the `default` value will not update
    /// already existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnEmail
    ///
    open func updateEmailColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnEmail {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/email/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnEmail = { response in
            return AppwriteModels.ColumnEmail.from(map: response as! [String: Any])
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
    /// Create an enumeration column. The `elements` param acts as a white-list of
    /// accepted values for this column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - elements: [String]
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - array: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnEnum
    ///
    open func createEnumColumn(
        databaseId: String,
        tableId: String,
        key: String,
        elements: [String],
        `required`: Bool,
        `default`: String? = nil,
        array: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnEnum {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/enum"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "elements": elements,
            "required": `required`,
            "default": `default`,
            "array": array,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnEnum = { response in
            return AppwriteModels.ColumnEnum.from(map: response as! [String: Any])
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
    /// Update an enum column. Changing the `default` value will not update already
    /// existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - elements: [String]
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnEnum
    ///
    open func updateEnumColumn(
        databaseId: String,
        tableId: String,
        key: String,
        elements: [String],
        `required`: Bool,
        `default`: String? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnEnum {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/enum/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "elements": elements,
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnEnum = { response in
            return AppwriteModels.ColumnEnum.from(map: response as! [String: Any])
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
    /// Create a float column. Optionally, minimum and maximum values can be
    /// provided.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - min: Double (optional)
    ///   - max: Double (optional)
    ///   - default: Double (optional)
    ///   - array: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnFloat
    ///
    open func createFloatColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        min: Double? = nil,
        max: Double? = nil,
        `default`: Double? = nil,
        array: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnFloat {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/float"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "min": min,
            "max": max,
            "default": `default`,
            "array": array,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnFloat = { response in
            return AppwriteModels.ColumnFloat.from(map: response as! [String: Any])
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
    /// Update a float column. Changing the `default` value will not update already
    /// existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: Double (optional)
    ///   - min: Double (optional)
    ///   - max: Double (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnFloat
    ///
    open func updateFloatColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: Double? = nil,
        min: Double? = nil,
        max: Double? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnFloat {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/float/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "min": min,
            "max": max,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnFloat = { response in
            return AppwriteModels.ColumnFloat.from(map: response as! [String: Any])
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
    /// Create an integer column. Optionally, minimum and maximum values can be
    /// provided.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - min: Int (optional)
    ///   - max: Int (optional)
    ///   - default: Int (optional)
    ///   - array: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnInteger
    ///
    open func createIntegerColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        min: Int? = nil,
        max: Int? = nil,
        `default`: Int? = nil,
        array: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnInteger {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/integer"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "min": min,
            "max": max,
            "default": `default`,
            "array": array,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnInteger = { response in
            return AppwriteModels.ColumnInteger.from(map: response as! [String: Any])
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
    /// Update an integer column. Changing the `default` value will not update
    /// already existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: Int (optional)
    ///   - min: Int (optional)
    ///   - max: Int (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnInteger
    ///
    open func updateIntegerColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: Int? = nil,
        min: Int? = nil,
        max: Int? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnInteger {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/integer/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "min": min,
            "max": max,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnInteger = { response in
            return AppwriteModels.ColumnInteger.from(map: response as! [String: Any])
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
    /// Create IP address column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - array: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnIp
    ///
    open func createIpColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        array: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnIp {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/ip"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "default": `default`,
            "array": array,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnIp = { response in
            return AppwriteModels.ColumnIp.from(map: response as! [String: Any])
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
    /// Update an ip column. Changing the `default` value will not update already
    /// existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnIp
    ///
    open func updateIpColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnIp {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/ip/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnIp = { response in
            return AppwriteModels.ColumnIp.from(map: response as! [String: Any])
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
    /// Create a geometric line column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: [[AnyCodable]] (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnLine
    ///
    open func createLineColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: [[AnyCodable]]? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnLine {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/line"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "default": `default`,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnLine = { response in
            return AppwriteModels.ColumnLine.from(map: response as! [String: Any])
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
    /// Update a line column. Changing the `default` value will not update already
    /// existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: [[AnyCodable]] (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnLine
    ///
    open func updateLineColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: [[AnyCodable]]? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnLine {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/line/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnLine = { response in
            return AppwriteModels.ColumnLine.from(map: response as! [String: Any])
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
    /// Create a longtext column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - array: Bool (optional)
    ///   - encrypt: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnLongtext
    ///
    open func createLongtextColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        array: Bool? = nil,
        encrypt: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnLongtext {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/longtext"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "default": `default`,
            "array": array,
            "encrypt": encrypt,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnLongtext = { response in
            return AppwriteModels.ColumnLongtext.from(map: response as! [String: Any])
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
    /// Update a longtext column. Changing the `default` value will not update
    /// already existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnLongtext
    ///
    open func updateLongtextColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnLongtext {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/longtext/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnLongtext = { response in
            return AppwriteModels.ColumnLongtext.from(map: response as! [String: Any])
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
    /// Create a mediumtext column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - array: Bool (optional)
    ///   - encrypt: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnMediumtext
    ///
    open func createMediumtextColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        array: Bool? = nil,
        encrypt: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnMediumtext {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/mediumtext"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "default": `default`,
            "array": array,
            "encrypt": encrypt,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnMediumtext = { response in
            return AppwriteModels.ColumnMediumtext.from(map: response as! [String: Any])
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
    /// Update a mediumtext column. Changing the `default` value will not update
    /// already existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnMediumtext
    ///
    open func updateMediumtextColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnMediumtext {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/mediumtext/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnMediumtext = { response in
            return AppwriteModels.ColumnMediumtext.from(map: response as! [String: Any])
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
    /// Create a geometric point column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: [Double] (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnPoint
    ///
    open func createPointColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: [Double]? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnPoint {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/point"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "default": `default`,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnPoint = { response in
            return AppwriteModels.ColumnPoint.from(map: response as! [String: Any])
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
    /// Update a point column. Changing the `default` value will not update already
    /// existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: [Double] (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnPoint
    ///
    open func updatePointColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: [Double]? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnPoint {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/point/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnPoint = { response in
            return AppwriteModels.ColumnPoint.from(map: response as! [String: Any])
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
    /// Create a geometric polygon column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: [[AnyCodable]] (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnPolygon
    ///
    open func createPolygonColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: [[AnyCodable]]? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnPolygon {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/polygon"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "default": `default`,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnPolygon = { response in
            return AppwriteModels.ColumnPolygon.from(map: response as! [String: Any])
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
    /// Update a polygon column. Changing the `default` value will not update
    /// already existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: [[AnyCodable]] (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnPolygon
    ///
    open func updatePolygonColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: [[AnyCodable]]? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnPolygon {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/polygon/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnPolygon = { response in
            return AppwriteModels.ColumnPolygon.from(map: response as! [String: Any])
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
    /// Create relationship column. [Learn more about relationship
    /// columns](https://appwrite.io/docs/databases-relationships#relationship-columns).
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - relatedTableId: String
    ///   - type: AppwriteEnums.RelationshipType
    ///   - twoWay: Bool (optional)
    ///   - key: String (optional)
    ///   - twoWayKey: String (optional)
    ///   - onDelete: AppwriteEnums.RelationMutate (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnRelationship
    ///
    open func createRelationshipColumn(
        databaseId: String,
        tableId: String,
        relatedTableId: String,
        type: AppwriteEnums.RelationshipType,
        twoWay: Bool? = nil,
        key: String? = nil,
        twoWayKey: String? = nil,
        onDelete: AppwriteEnums.RelationMutate? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnRelationship {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/relationship"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "relatedTableId": relatedTableId,
            "type": type.rawValue,
            "twoWay": twoWay,
            "key": key,
            "twoWayKey": twoWayKey,
            "onDelete": onDelete?.rawValue,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnRelationship = { response in
            return AppwriteModels.ColumnRelationship.from(map: response as! [String: Any])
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
    /// Update relationship column. [Learn more about relationship
    /// columns](https://appwrite.io/docs/databases-relationships#relationship-columns).
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - onDelete: AppwriteEnums.RelationMutate (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnRelationship
    ///
    open func updateRelationshipColumn(
        databaseId: String,
        tableId: String,
        key: String,
        onDelete: AppwriteEnums.RelationMutate? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnRelationship {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/relationship/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "onDelete": onDelete?.rawValue,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnRelationship = { response in
            return AppwriteModels.ColumnRelationship.from(map: response as! [String: Any])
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
    /// Create a string column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - size: Int
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - array: Bool (optional)
    ///   - encrypt: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnString
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.9.0. Please use `TablesDB.createTextColumn` instead.")
    open func createStringColumn(
        databaseId: String,
        tableId: String,
        key: String,
        size: Int,
        `required`: Bool,
        `default`: String? = nil,
        array: Bool? = nil,
        encrypt: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnString {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/string"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "size": size,
            "required": `required`,
            "default": `default`,
            "array": array,
            "encrypt": encrypt,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnString = { response in
            return AppwriteModels.ColumnString.from(map: response as! [String: Any])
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
    /// Update a string column. Changing the `default` value will not update
    /// already existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - size: Int (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnString
    ///
    @available(*, deprecated, message: "This API has been deprecated since 1.8.0. Please use `TablesDB.updateTextColumn` instead.")
    open func updateStringColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        size: Int? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnString {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/string/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "size": size,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnString = { response in
            return AppwriteModels.ColumnString.from(map: response as! [String: Any])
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
    /// Create a text column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - array: Bool (optional)
    ///   - encrypt: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnText
    ///
    open func createTextColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        array: Bool? = nil,
        encrypt: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnText {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/text"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "default": `default`,
            "array": array,
            "encrypt": encrypt,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnText = { response in
            return AppwriteModels.ColumnText.from(map: response as! [String: Any])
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
    /// Update a text column. Changing the `default` value will not update already
    /// existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnText
    ///
    open func updateTextColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnText {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/text/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnText = { response in
            return AppwriteModels.ColumnText.from(map: response as! [String: Any])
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
    /// Create a URL column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - array: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnUrl
    ///
    open func createUrlColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        array: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnUrl {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/url"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "required": `required`,
            "default": `default`,
            "array": array,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnUrl = { response in
            return AppwriteModels.ColumnUrl.from(map: response as! [String: Any])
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
    /// Update an url column. Changing the `default` value will not update already
    /// existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnUrl
    ///
    open func updateUrlColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnUrl {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/url/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnUrl = { response in
            return AppwriteModels.ColumnUrl.from(map: response as! [String: Any])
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
    /// Create a varchar column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - size: Int
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - array: Bool (optional)
    ///   - encrypt: Bool (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnVarchar
    ///
    open func createVarcharColumn(
        databaseId: String,
        tableId: String,
        key: String,
        size: Int,
        `required`: Bool,
        `default`: String? = nil,
        array: Bool? = nil,
        encrypt: Bool? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnVarchar {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/varchar"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "size": size,
            "required": `required`,
            "default": `default`,
            "array": array,
            "encrypt": encrypt,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnVarchar = { response in
            return AppwriteModels.ColumnVarchar.from(map: response as! [String: Any])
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
    /// Update a varchar column. Changing the `default` value will not update
    /// already existing rows.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - required: Bool
    ///   - default: String (optional)
    ///   - size: Int (optional)
    ///   - newKey: String (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnVarchar
    ///
    open func updateVarcharColumn(
        databaseId: String,
        tableId: String,
        key: String,
        `required`: Bool,
        `default`: String? = nil,
        size: Int? = nil,
        newKey: String? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnVarchar {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/varchar/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any?] = [
            "required": `required`,
            "default": `default`,
            "size": size,
            "newKey": newKey,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnVarchar = { response in
            return AppwriteModels.ColumnVarchar.from(map: response as! [String: Any])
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
    /// Get column by ID.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func getColumn(
        databaseId: String,
        tableId: String,
        key: String
    ) async throws -> Any {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> Any = { response in
            guard let responseMap = response as? [String: Any] else {
                throw AppwriteError(message: "Expected object response when hydrating a response model")
            }
            if String(describing: responseMap["type"] ?? "") == "string" && String(describing: responseMap["format"] ?? "") == "email" {
                return AppwriteModels.ColumnEmail.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "string" && String(describing: responseMap["format"] ?? "") == "enum" {
                return AppwriteModels.ColumnEnum.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "string" && String(describing: responseMap["format"] ?? "") == "url" {
                return AppwriteModels.ColumnUrl.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "string" && String(describing: responseMap["format"] ?? "") == "ip" {
                return AppwriteModels.ColumnIp.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "boolean" {
                return AppwriteModels.ColumnBoolean.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "bigint" {
                return AppwriteModels.ColumnBigint.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "integer" {
                return AppwriteModels.ColumnInteger.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "double" {
                return AppwriteModels.ColumnFloat.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "datetime" {
                return AppwriteModels.ColumnDatetime.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "relationship" {
                return AppwriteModels.ColumnRelationship.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "point" {
                return AppwriteModels.ColumnPoint.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "linestring" {
                return AppwriteModels.ColumnLine.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "polygon" {
                return AppwriteModels.ColumnPolygon.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "varchar" {
                return AppwriteModels.ColumnVarchar.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "text" {
                return AppwriteModels.ColumnText.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "mediumtext" {
                return AppwriteModels.ColumnMediumtext.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "longtext" {
                return AppwriteModels.ColumnLongtext.from(map: responseMap)
            }
            if String(describing: responseMap["type"] ?? "") == "string" {
                return AppwriteModels.ColumnString.from(map: responseMap)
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
    /// Deletes a column.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteColumn(
        databaseId: String,
        tableId: String,
        key: String
    ) async throws -> Any {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/columns/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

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
    /// List indexes on the table.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnIndexList
    ///
    open func listIndexes(
        databaseId: String,
        tableId: String,
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.ColumnIndexList {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/indexes"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnIndexList = { response in
            return AppwriteModels.ColumnIndexList.from(map: response as! [String: Any])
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
    /// Creates an index on the columns listed. Your index should include all the
    /// columns you will query in a single request.
    /// Type can be `key`, `fulltext`, `unique`, `spatial`, or `trigram`. `trigram`
    /// is only available on PostgreSQL and lets `contains`, `startsWith`, and
    /// `endsWith` queries on string columns use an index.
    /// Relationship columns can be indexed only on the side that stores the
    /// related ID on this table: either side of a one-to-one, the parent side of a
    /// many-to-one, or the child side of a one-to-many. Many-to-many
    /// relationships, the parent side of a one-to-many, and the child side of a
    /// many-to-one store nothing on this table and cannot be indexed.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    ///   - type: AppwriteEnums.TablesDBIndexType
    ///   - columns: [String]
    ///   - orders: [AppwriteEnums.OrderBy] (optional)
    ///   - lengths: [Int] (optional)
    ///   - description: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnIndex
    ///
    open func createIndex(
        databaseId: String,
        tableId: String,
        key: String,
        type: AppwriteEnums.TablesDBIndexType,
        columns: [String],
        orders: [AppwriteEnums.OrderBy]? = nil,
        lengths: [Int]? = nil,
        description: String? = nil
    ) async throws -> AppwriteModels.ColumnIndex {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/indexes"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "key": key,
            "type": type.rawValue,
            "columns": columns,
            "orders": orders?.map { $0.rawValue },
            "lengths": lengths,
            "description": description,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnIndex = { response in
            return AppwriteModels.ColumnIndex.from(map: response as! [String: Any])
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
    /// Get index by ID.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.ColumnIndex
    ///
    open func getIndex(
        databaseId: String,
        tableId: String,
        key: String
    ) async throws -> AppwriteModels.ColumnIndex {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/indexes/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.ColumnIndex = { response in
            return AppwriteModels.ColumnIndex.from(map: response as! [String: Any])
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
    /// Delete an index.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - key: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteIndex(
        databaseId: String,
        tableId: String,
        key: String
    ) async throws -> Any {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if key.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"key\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/indexes/{key}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{key}", with: try Client.encodePath(key))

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
    /// Get a list of all the user's rows in a given table. You can use the query
    /// params to filter your results.
    ///
    /// Rows returned by aggregate, groupBy or distinct queries hold only the
    /// columns they select, group or aggregate, typed as a row types them, with a
    /// joined column named by its join alias (`alias.column`). The response omits
    /// their `$id`, `$sequence`, `$createdAt`, `$updatedAt`, `$permissions`,
    /// `$databaseId` and `$tableId` unless they select or group it, and those of a
    /// right or full join row that no row of this table matched. SDK row models
    /// fill omitted system columns with empty values.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - queries: [String] (optional)
    ///   - transactionId: String (optional)
    ///   - total: Bool (optional)
    ///   - ttl: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func listRows<T>(
        databaseId: String,
        tableId: String,
        queries: [String]? = nil,
        transactionId: String? = nil,
        total: Bool? = nil,
        ttl: Int? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.RowList<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "transactionId": transactionId,
            "total": total,
            "ttl": ttl,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.RowList<T> = { response in
            return AppwriteModels.RowList.from(map: response as! [String: Any])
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
    /// Get a list of all the user's rows in a given table. You can use the query
    /// params to filter your results.
    ///
    /// Rows returned by aggregate, groupBy or distinct queries hold only the
    /// columns they select, group or aggregate, typed as a row types them, with a
    /// joined column named by its join alias (`alias.column`). The response omits
    /// their `$id`, `$sequence`, `$createdAt`, `$updatedAt`, `$permissions`,
    /// `$databaseId` and `$tableId` unless they select or group it, and those of a
    /// right or full join row that no row of this table matched. SDK row models
    /// fill omitted system columns with empty values.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - queries: [String] (optional)
    ///   - transactionId: String (optional)
    ///   - total: Bool (optional)
    ///   - ttl: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func listRows(
        databaseId: String,
        tableId: String,
        queries: [String]? = nil,
        transactionId: String? = nil,
        total: Bool? = nil,
        ttl: Int? = nil
    ) async throws -> AppwriteModels.RowList<[String: AnyCodable]> {
        return try await listRows(
            databaseId: databaseId,
            tableId: tableId,
            queries: queries,
            transactionId: transactionId,
            total: total,
            ttl: ttl,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Create a new Row. Before using this route, you should create a new table
    /// resource using either a [server
    /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
    /// API or directly from your database console.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - data: Any
    ///   - permissions: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func createRow<T>(
        databaseId: String,
        tableId: String,
        rowId: String,
        data: Any,
        permissions: [String]? = nil,
        transactionId: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Row<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "rowId": rowId,
            "data": data,
            "permissions": permissions,
            "transactionId": transactionId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Row<T> = { response in
            return AppwriteModels.Row.from(map: response as! [String: Any])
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
    /// Create a new Row. Before using this route, you should create a new table
    /// resource using either a [server
    /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
    /// API or directly from your database console.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - data: Any
    ///   - permissions: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func createRow(
        databaseId: String,
        tableId: String,
        rowId: String,
        data: Any,
        permissions: [String]? = nil,
        transactionId: String? = nil
    ) async throws -> AppwriteModels.Row<[String: AnyCodable]> {
        return try await createRow(
            databaseId: databaseId,
            tableId: tableId,
            rowId: rowId,
            data: data,
            permissions: permissions,
            transactionId: transactionId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Create new Rows. Before using this route, you should create a new table
    /// resource using either a [server
    /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
    /// API or directly from your database console.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rows: [AnyCodable]
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func createRows<T>(
        databaseId: String,
        tableId: String,
        rows: [AnyCodable],
        transactionId: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.RowList<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "rows": rows,
            "transactionId": transactionId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.RowList<T> = { response in
            return AppwriteModels.RowList.from(map: response as! [String: Any])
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
    /// Create new Rows. Before using this route, you should create a new table
    /// resource using either a [server
    /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
    /// API or directly from your database console.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rows: [AnyCodable]
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func createRows(
        databaseId: String,
        tableId: String,
        rows: [AnyCodable],
        transactionId: String? = nil
    ) async throws -> AppwriteModels.RowList<[String: AnyCodable]> {
        return try await createRows(
            databaseId: databaseId,
            tableId: tableId,
            rows: rows,
            transactionId: transactionId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Create or update Rows. Before using this route, you should create a new
    /// table resource using either a [server
    /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
    /// API or directly from your database console.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rows: [AnyCodable]
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func upsertRows<T>(
        databaseId: String,
        tableId: String,
        rows: [AnyCodable],
        transactionId: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.RowList<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "rows": rows,
            "transactionId": transactionId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.RowList<T> = { response in
            return AppwriteModels.RowList.from(map: response as! [String: Any])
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
    /// Create or update Rows. Before using this route, you should create a new
    /// table resource using either a [server
    /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
    /// API or directly from your database console.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rows: [AnyCodable]
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func upsertRows(
        databaseId: String,
        tableId: String,
        rows: [AnyCodable],
        transactionId: String? = nil
    ) async throws -> AppwriteModels.RowList<[String: AnyCodable]> {
        return try await upsertRows(
            databaseId: databaseId,
            tableId: tableId,
            rows: rows,
            transactionId: transactionId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update all rows that match your queries, if no queries are submitted then
    /// all rows are updated. You can pass only specific fields to be updated.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - data: Any (optional)
    ///   - queries: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func updateRows<T>(
        databaseId: String,
        tableId: String,
        data: Any? = nil,
        queries: [String]? = nil,
        transactionId: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.RowList<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "data": data,
            "queries": queries,
            "transactionId": transactionId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.RowList<T> = { response in
            return AppwriteModels.RowList.from(map: response as! [String: Any])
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
    /// Update all rows that match your queries, if no queries are submitted then
    /// all rows are updated. You can pass only specific fields to be updated.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - data: Any (optional)
    ///   - queries: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func updateRows(
        databaseId: String,
        tableId: String,
        data: Any? = nil,
        queries: [String]? = nil,
        transactionId: String? = nil
    ) async throws -> AppwriteModels.RowList<[String: AnyCodable]> {
        return try await updateRows(
            databaseId: databaseId,
            tableId: tableId,
            data: data,
            queries: queries,
            transactionId: transactionId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Bulk delete rows using queries, if no queries are passed then all rows are
    /// deleted.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - queries: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func deleteRows<T>(
        databaseId: String,
        tableId: String,
        queries: [String]? = nil,
        transactionId: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.RowList<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "transactionId": transactionId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.RowList<T> = { response in
            return AppwriteModels.RowList.from(map: response as! [String: Any])
        }

        return try await client.call(
            method: "DELETE",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams,
            converter: converter
        )
    }

    ///
    /// Bulk delete rows using queries, if no queries are passed then all rows are
    /// deleted.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - queries: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func deleteRows(
        databaseId: String,
        tableId: String,
        queries: [String]? = nil,
        transactionId: String? = nil
    ) async throws -> AppwriteModels.RowList<[String: AnyCodable]> {
        return try await deleteRows(
            databaseId: databaseId,
            tableId: tableId,
            queries: queries,
            transactionId: transactionId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Get a list of all the user's rows in a given table using a POST request.
    /// This behaves identically to the list rows endpoint but accepts the queries
    /// in the request body, allowing much larger `queries` arrays than can fit in
    /// a URL query string.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - queries: [String] (optional)
    ///   - transactionId: String (optional)
    ///   - total: Bool (optional)
    ///   - ttl: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func createQuery<T>(
        databaseId: String,
        tableId: String,
        queries: [String]? = nil,
        transactionId: String? = nil,
        total: Bool? = nil,
        ttl: Int? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.RowList<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows/query"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "transactionId": transactionId,
            "total": total,
            "ttl": ttl,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.RowList<T> = { response in
            return AppwriteModels.RowList.from(map: response as! [String: Any])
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
    /// Get a list of all the user's rows in a given table using a POST request.
    /// This behaves identically to the list rows endpoint but accepts the queries
    /// in the request body, allowing much larger `queries` arrays than can fit in
    /// a URL query string.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - queries: [String] (optional)
    ///   - transactionId: String (optional)
    ///   - total: Bool (optional)
    ///   - ttl: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.RowList<T>
    ///
    open func createQuery(
        databaseId: String,
        tableId: String,
        queries: [String]? = nil,
        transactionId: String? = nil,
        total: Bool? = nil,
        ttl: Int? = nil
    ) async throws -> AppwriteModels.RowList<[String: AnyCodable]> {
        return try await createQuery(
            databaseId: databaseId,
            tableId: tableId,
            queries: queries,
            transactionId: transactionId,
            total: total,
            ttl: ttl,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Get a row by its unique ID. This endpoint response returns a JSON object
    /// with the row data.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - queries: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func getRow<T>(
        databaseId: String,
        tableId: String,
        rowId: String,
        queries: [String]? = nil,
        transactionId: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Row<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if rowId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"rowId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{rowId}", with: try Client.encodePath(rowId))

        let apiParams: [String: Any?] = [
            "queries": queries,
            "transactionId": transactionId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Row<T> = { response in
            return AppwriteModels.Row.from(map: response as! [String: Any])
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
    /// Get a row by its unique ID. This endpoint response returns a JSON object
    /// with the row data.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - queries: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func getRow(
        databaseId: String,
        tableId: String,
        rowId: String,
        queries: [String]? = nil,
        transactionId: String? = nil
    ) async throws -> AppwriteModels.Row<[String: AnyCodable]> {
        return try await getRow(
            databaseId: databaseId,
            tableId: tableId,
            rowId: rowId,
            queries: queries,
            transactionId: transactionId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Create or update a Row. Before using this route, you should create a new
    /// table resource using either a [server
    /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
    /// API or directly from your database console.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - data: Any (optional)
    ///   - permissions: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func upsertRow<T>(
        databaseId: String,
        tableId: String,
        rowId: String,
        data: Any? = nil,
        permissions: [String]? = nil,
        transactionId: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Row<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if rowId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"rowId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{rowId}", with: try Client.encodePath(rowId))

        let apiParams: [String: Any?] = [
            "data": data,
            "permissions": permissions,
            "transactionId": transactionId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Row<T> = { response in
            return AppwriteModels.Row.from(map: response as! [String: Any])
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
    /// Create or update a Row. Before using this route, you should create a new
    /// table resource using either a [server
    /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
    /// API or directly from your database console.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - data: Any (optional)
    ///   - permissions: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func upsertRow(
        databaseId: String,
        tableId: String,
        rowId: String,
        data: Any? = nil,
        permissions: [String]? = nil,
        transactionId: String? = nil
    ) async throws -> AppwriteModels.Row<[String: AnyCodable]> {
        return try await upsertRow(
            databaseId: databaseId,
            tableId: tableId,
            rowId: rowId,
            data: data,
            permissions: permissions,
            transactionId: transactionId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Update a row by its unique ID. Using the patch method you can pass only
    /// specific fields that will get updated.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - data: Any (optional)
    ///   - permissions: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func updateRow<T>(
        databaseId: String,
        tableId: String,
        rowId: String,
        data: Any? = nil,
        permissions: [String]? = nil,
        transactionId: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Row<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if rowId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"rowId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{rowId}", with: try Client.encodePath(rowId))

        let apiParams: [String: Any?] = [
            "data": data,
            "permissions": permissions,
            "transactionId": transactionId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Row<T> = { response in
            return AppwriteModels.Row.from(map: response as! [String: Any])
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
    /// Update a row by its unique ID. Using the patch method you can pass only
    /// specific fields that will get updated.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - data: Any (optional)
    ///   - permissions: [String] (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func updateRow(
        databaseId: String,
        tableId: String,
        rowId: String,
        data: Any? = nil,
        permissions: [String]? = nil,
        transactionId: String? = nil
    ) async throws -> AppwriteModels.Row<[String: AnyCodable]> {
        return try await updateRow(
            databaseId: databaseId,
            tableId: tableId,
            rowId: rowId,
            data: data,
            permissions: permissions,
            transactionId: transactionId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Delete a row by its unique ID.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteRow(
        databaseId: String,
        tableId: String,
        rowId: String,
        transactionId: String? = nil
    ) async throws -> Any {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if rowId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"rowId\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{rowId}", with: try Client.encodePath(rowId))

        let apiParams: [String: Any?] = [
            "transactionId": transactionId
        ]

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
    /// Decrement a specific column of a row by a given value.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - column: String
    ///   - value: Double (optional)
    ///   - min: Double (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func decrementRowColumn<T>(
        databaseId: String,
        tableId: String,
        rowId: String,
        column: String,
        value: Double? = nil,
        min: Double? = nil,
        transactionId: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Row<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if rowId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"rowId\"")
        }
        if column.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"column\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}/{column}/decrement"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{rowId}", with: try Client.encodePath(rowId))
            .replacingOccurrences(of: "{column}", with: try Client.encodePath(column))

        let apiParams: [String: Any?] = [
            "value": value,
            "min": min,
            "transactionId": transactionId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Row<T> = { response in
            return AppwriteModels.Row.from(map: response as! [String: Any])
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
    /// Decrement a specific column of a row by a given value.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - column: String
    ///   - value: Double (optional)
    ///   - min: Double (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func decrementRowColumn(
        databaseId: String,
        tableId: String,
        rowId: String,
        column: String,
        value: Double? = nil,
        min: Double? = nil,
        transactionId: String? = nil
    ) async throws -> AppwriteModels.Row<[String: AnyCodable]> {
        return try await decrementRowColumn(
            databaseId: databaseId,
            tableId: tableId,
            rowId: rowId,
            column: column,
            value: value,
            min: min,
            transactionId: transactionId,
            nestedType: [String: AnyCodable].self
        )
    }
    ///
    /// Increment a specific column of a row by a given value.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - column: String
    ///   - value: Double (optional)
    ///   - max: Double (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func incrementRowColumn<T>(
        databaseId: String,
        tableId: String,
        rowId: String,
        column: String,
        value: Double? = nil,
        max: Double? = nil,
        transactionId: String? = nil,
        nestedType: T.Type
    ) async throws -> AppwriteModels.Row<T> {
        if databaseId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"databaseId\"")
        }
        if tableId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"tableId\"")
        }
        if rowId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"rowId\"")
        }
        if column.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"column\"")
        }

        let apiPath: String = "/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}/{column}/increment"
            .replacingOccurrences(of: "{databaseId}", with: try Client.encodePath(databaseId))
            .replacingOccurrences(of: "{tableId}", with: try Client.encodePath(tableId))
            .replacingOccurrences(of: "{rowId}", with: try Client.encodePath(rowId))
            .replacingOccurrences(of: "{column}", with: try Client.encodePath(column))

        let apiParams: [String: Any?] = [
            "value": value,
            "max": max,
            "transactionId": transactionId,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Row<T> = { response in
            return AppwriteModels.Row.from(map: response as! [String: Any])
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
    /// Increment a specific column of a row by a given value.
    ///
    /// - Parameters:
    ///   - databaseId: String
    ///   - tableId: String
    ///   - rowId: String
    ///   - column: String
    ///   - value: Double (optional)
    ///   - max: Double (optional)
    ///   - transactionId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Row<T>
    ///
    open func incrementRowColumn(
        databaseId: String,
        tableId: String,
        rowId: String,
        column: String,
        value: Double? = nil,
        max: Double? = nil,
        transactionId: String? = nil
    ) async throws -> AppwriteModels.Row<[String: AnyCodable]> {
        return try await incrementRowColumn(
            databaseId: databaseId,
            tableId: tableId,
            rowId: rowId,
            column: column,
            value: value,
            max: max,
            transactionId: transactionId,
            nestedType: [String: AnyCodable].self
        )
    }
}
