import AppwriteEnums
import AppwriteModels
import AsyncHTTPClient
import Foundation
import JSONCodable
import NIO

/// The Sandboxes service allows you to create isolated workspaces that run commands and hold files.
open class Sandboxes: Service {

    ///
    /// List the sandboxes of the project. URLs are left out of the list; get a
    /// sandbox to read its URL.
    ///
    /// - Parameters:
    ///   - queries: [String] (optional)
    ///   - total: Bool (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SandboxList
    ///
    open func list(
        queries: [String]? = nil,
        total: Bool? = nil
    ) async throws -> AppwriteModels.SandboxList {
        let apiPath: String = "/sandboxes"

        let apiParams: [String: Any?] = [
            "queries": queries,
            "total": total,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SandboxList = { response in
            return AppwriteModels.SandboxList.from(map: response as! [String: Any])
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
    /// Create an isolated sandbox and wait until it is ready. Every sandbox runs
    /// the same prepared image, with Node.js, Bun, Deno, Python, Go and Rust
    /// installed through mise, and the Appwrite CLI, git, gh and common build
    /// tools. Then run commands in it with create execution, manage its files, and
    /// start background processes and terminals. Variables are set in the
    /// environment of everything the sandbox runs. A sandbox is stopped after
    /// `idleTimeout` seconds without traffic: its files, including packages
    /// installed anywhere in it, are saved and the sandbox starts again on the
    /// next call that uses it. Running processes do not survive a stop.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - specification: String (optional)
    ///   - timeout: Int (optional)
    ///   - idleTimeout: Int (optional)
    ///   - variables: Any (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Sandbox
    ///
    open func create(
        sandboxId: String,
        specification: String? = nil,
        timeout: Int? = nil,
        idleTimeout: Int? = nil,
        variables: Any? = nil
    ) async throws -> AppwriteModels.Sandbox {
        let apiPath: String = "/sandboxes"

        let apiParams: [String: Any?] = [
            "sandboxId": sandboxId,
            "specification": specification,
            "timeout": timeout,
            "idleTimeout": idleTimeout,
            "variables": variables,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Sandbox = { response in
            return AppwriteModels.Sandbox.from(map: response as! [String: Any])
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
    /// Get a sandbox by its unique ID, including its current status and URL. A
    /// sandbox removed by its idle timeout is no longer found.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Sandbox
    ///
    open func get(
        sandboxId: String
    ) async throws -> AppwriteModels.Sandbox {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Sandbox = { response in
            return AppwriteModels.Sandbox.from(map: response as! [String: Any])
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
    /// Delete a sandbox, running or stopped. Its URL and the URLs of its exposed
    /// ports stop working immediately, and its files are discarded: a stopped
    /// sandbox's saved files can no longer be started from.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func delete(
        sandboxId: String
    ) async throws -> Any {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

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
    /// Run a shell command in a sandbox and wait for it to exit. The command runs
    /// through `/bin/sh -c` in the workspace directory, with the sandbox's
    /// variables. One execution runs at a time per sandbox; for commands that
    /// should run alongside each other, keep running, or stream their output as it
    /// is written, start a process instead.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - command: String
    ///   - timeout: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SandboxExecution
    ///
    open func createExecution(
        sandboxId: String,
        command: String,
        timeout: Int? = nil
    ) async throws -> AppwriteModels.SandboxExecution {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/executions"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        let apiParams: [String: Any?] = [
            "command": command,
            "timeout": timeout,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SandboxExecution = { response in
            return AppwriteModels.SandboxExecution.from(map: response as! [String: Any])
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
    /// List the files and directories in a directory of a sandbox's workspace.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - path: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SandboxFileList
    ///
    open func listFiles(
        sandboxId: String,
        path: String? = nil
    ) async throws -> AppwriteModels.SandboxFileList {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/files"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        let apiParams: [String: Any?] = [
            "path": path
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SandboxFileList = { response in
            return AppwriteModels.SandboxFileList.from(map: response as! [String: Any])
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
    /// Upload a file into a sandbox's workspace, creating its parent directories
    /// and replacing a file already at the path. Files are limited to 5 MB; for
    /// larger files, download them from inside the sandbox with an execution.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - path: String
    ///   - file: InputFile
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SandboxFile
    ///
    open func createFile(
        sandboxId: String,
        path: String,
        file: InputFile,
        onProgress: ((UploadProgress) -> Void)? = nil
    ) async throws -> AppwriteModels.SandboxFile {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/files"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        var apiParams: [String: Any?] = [
            "path": path,
            "file": file,
        ]

        var apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "multipart/form-data",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SandboxFile = { response in
            return AppwriteModels.SandboxFile.from(map: response as! [String: Any])
        }

        let idParamName: String? = nil
        let paramName = "file"
        return try await client.chunkedUpload(
            path: apiPath,
            headers: &apiHeaders,
            params: &apiParams,
            paramName: paramName,
            idParamName: idParamName,
            converter: converter,
            onProgress: onProgress,
            method: "POST"
        )
    }
    ///
    /// Delete a file from a sandbox's workspace. A directory is deleted with
    /// everything in it.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - path: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteFile(
        sandboxId: String,
        path: String
    ) async throws -> Any {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/files"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        let apiParams: [String: Any?] = [
            "path": path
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
    /// Download a file from a sandbox's workspace. Files are limited to 50 MB; for
    /// larger files, upload them from inside the sandbox with an execution.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - path: String
    /// - Throws: Exception if the request fails
    /// - Returns: ByteBuffer
    ///
    open func getFileDownload(
        sandboxId: String,
        path: String
    ) async throws -> ByteBuffer {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/files/download"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        let apiParams: [String: Any?] = [
            "path": path
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "*/*",
        ]

        return try await client.call(
            method: "GET",
            path: apiPath,
            headers: apiHeaders,
            params: apiParams
        )
    }
    ///
    /// Create a new sandbox from the files of an existing one, and wait until it
    /// is ready. The fork starts with every file the source sandbox has at the
    /// moment of the call, including packages installed anywhere in it, and runs
    /// with the same size, timeouts and variables. From then on the two are
    /// independent: changes in one never reach the other. A running source keeps
    /// running: its files are saved first, which pauses new requests to it for a
    /// moment. A stopped source is forked from the files it saved when it stopped.
    /// Running processes are not copied, and the fork gets its own URL and preview
    /// URLs.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - forkId: String (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Sandbox
    ///
    open func createFork(
        sandboxId: String,
        forkId: String? = nil
    ) async throws -> AppwriteModels.Sandbox {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/forks"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        let apiParams: [String: Any?] = [
            "forkId": forkId
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Sandbox = { response in
            return AppwriteModels.Sandbox.from(map: response as! [String: Any])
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
    /// List a sandbox's ports: those something listens on, such as a dev server,
    /// and those exposed to the internet, each exposed one with its public URL.
    /// Nothing has to be declared: a server shows up as soon as it listens. A port
    /// is reachable from the internet only once it is exposed. Like an execution,
    /// this answers 409 while another execution runs.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SandboxPortList
    ///
    open func listPorts(
        sandboxId: String
    ) async throws -> AppwriteModels.SandboxPortList {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/ports"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SandboxPortList = { response in
            return AppwriteModels.SandboxPortList.from(map: response as! [String: Any])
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
    /// Expose a port of a sandbox to the internet, such as a dev server's. The
    /// port gets its own public URL, which anyone can open, and which reaches only
    /// this port. A sandbox's ports are closed until exposed. Nothing has to
    /// listen on the port yet, and the URL stays the same while the sandbox is
    /// stopped and started again. Delete the port to close it.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - port: Int
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SandboxPort
    ///
    open func createPort(
        sandboxId: String,
        port: Int
    ) async throws -> AppwriteModels.SandboxPort {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/ports"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        let apiParams: [String: Any?] = [
            "port": port
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SandboxPort = { response in
            return AppwriteModels.SandboxPort.from(map: response as! [String: Any])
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
    /// Close an exposed port of a sandbox. Its URL stops working within seconds
    /// and is never handed out again: exposing the port again gives it a new URL.
    /// Whatever listens on the port keeps running inside the sandbox.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - port: Int
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deletePort(
        sandboxId: String,
        port: Int
    ) async throws -> Any {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/ports/{port}"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))
            .replacingOccurrences(of: "{port}", with: try Client.encodePath(port))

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
    /// List the processes of a sandbox, running and exited. A sandbox keeps up to
    /// 32: the oldest exited ones are dropped to make room for new ones.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SandboxProcessList
    ///
    open func listProcesses(
        sandboxId: String
    ) async throws -> AppwriteModels.SandboxProcessList {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/processes"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SandboxProcessList = { response in
            return AppwriteModels.SandboxProcessList.from(map: response as! [String: Any])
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
    /// Start a process in a sandbox that runs in the background, alongside
    /// executions and other processes: a dev server, a watcher, a long build. Read
    /// what it writes with get process output, send it input, and delete it to
    /// stop it.
    ///
    /// Set `pty` to run it on a terminal of `cols` by `rows`. Without a `command`,
    /// a terminal runs an interactive shell: type into it with create process
    /// input, draw its screen from get process output, and resize it with update
    /// process size.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - command: String (optional)
    ///   - pty: Bool (optional)
    ///   - cols: Int (optional)
    ///   - rows: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SandboxProcess
    ///
    open func createProcess(
        sandboxId: String,
        command: String? = nil,
        pty: Bool? = nil,
        cols: Int? = nil,
        rows: Int? = nil
    ) async throws -> AppwriteModels.SandboxProcess {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/processes"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        let apiParams: [String: Any?] = [
            "command": command,
            "pty": pty,
            "cols": cols,
            "rows": rows,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SandboxProcess = { response in
            return AppwriteModels.SandboxProcess.from(map: response as! [String: Any])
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
    /// Get a process of a sandbox, including whether it is still running and its
    /// exit code once it has exited.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - processId: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SandboxProcess
    ///
    open func getProcess(
        sandboxId: String,
        processId: String
    ) async throws -> AppwriteModels.SandboxProcess {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }
        if processId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"processId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/processes/{processId}"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))
            .replacingOccurrences(of: "{processId}", with: try Client.encodePath(processId))

        let apiParams: [String: Any] = [:]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SandboxProcess = { response in
            return AppwriteModels.SandboxProcess.from(map: response as! [String: Any])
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
    /// Delete a process from a sandbox. A running process is killed first,
    /// together with everything it started. Its output can no longer be read
    /// afterwards.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - processId: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func deleteProcess(
        sandboxId: String,
        processId: String
    ) async throws -> Any {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }
        if processId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"processId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/processes/{processId}"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))
            .replacingOccurrences(of: "{processId}", with: try Client.encodePath(processId))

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
    /// Send input to a running process: written to its stdin, or typed into its
    /// terminal, where control characters such as `\u0003` for Ctrl+C reach it as
    /// keystrokes. Include the newline to submit a line.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - processId: String
    ///   - data: String
    /// - Throws: Exception if the request fails
    /// - Returns: Any
    ///
    open func createProcessInput(
        sandboxId: String,
        processId: String,
        data: String
    ) async throws -> Any {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }
        if processId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"processId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/processes/{processId}/input"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))
            .replacingOccurrences(of: "{processId}", with: try Client.encodePath(processId))

        let apiParams: [String: Any?] = [
            "data": data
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
    /// Read what a process has written since `offset`, stdout and stderr together
    /// in the order written. With `wait`, the request waits up to that many
    /// seconds for output when there is none yet, so calling it in a loop from
    /// `nextOffset` streams the output as it is written. Once `running` is false
    /// and `data` is empty, everything has been read.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - processId: String
    ///   - offset: Int (optional)
    ///   - wait: Int (optional)
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SandboxProcessOutput
    ///
    open func getProcessOutput(
        sandboxId: String,
        processId: String,
        offset: Int? = nil,
        wait: Int? = nil
    ) async throws -> AppwriteModels.SandboxProcessOutput {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }
        if processId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"processId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/processes/{processId}/output"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))
            .replacingOccurrences(of: "{processId}", with: try Client.encodePath(processId))

        let apiParams: [String: Any?] = [
            "offset": offset,
            "wait": wait,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SandboxProcessOutput = { response in
            return AppwriteModels.SandboxProcessOutput.from(map: response as! [String: Any])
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
    /// Resize the terminal of a running process, for example when the window
    /// showing it is resized. Programs running on it are told of the new size.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - processId: String
    ///   - cols: Int
    ///   - rows: Int
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.SandboxProcess
    ///
    open func updateProcessSize(
        sandboxId: String,
        processId: String,
        cols: Int,
        rows: Int
    ) async throws -> AppwriteModels.SandboxProcess {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }
        if processId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"processId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/processes/{processId}/size"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))
            .replacingOccurrences(of: "{processId}", with: try Client.encodePath(processId))

        let apiParams: [String: Any?] = [
            "cols": cols,
            "rows": rows,
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.SandboxProcess = { response in
            return AppwriteModels.SandboxProcess.from(map: response as! [String: Any])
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
    /// Stop or start a sandbox. Stopping saves every file in the sandbox,
    /// including packages installed anywhere in it, then frees its compute. A stop
    /// answers at once with the sandbox `stopping`, and it becomes `stopped` when
    /// its files are saved; it cannot be started again until then. If the save
    /// fails, the sandbox keeps running and returns to `ready`. A stopped sandbox
    /// does not count toward your plan's running sandboxes. Starting brings it
    /// back with its files, variables and preview URLs, at a new sandbox URL.
    /// Running processes do not survive a stop. A stopped sandbox also starts by
    /// itself on the next call that runs a command, starts a process or works on
    /// its files. Calls on an existing process, and listing processes or ports,
    /// never start it: a stopped sandbox has no processes and no listening ports.
    ///
    /// - Parameters:
    ///   - sandboxId: String
    ///   - status: String
    /// - Throws: Exception if the request fails
    /// - Returns: AppwriteModels.Sandbox
    ///
    open func updateStatus(
        sandboxId: String,
        status: String
    ) async throws -> AppwriteModels.Sandbox {
        if sandboxId.isEmpty {
            throw AppwriteError(message: "Missing required parameter: \"sandboxId\"")
        }

        let apiPath: String = "/sandboxes/{sandboxId}/status"
            .replacingOccurrences(of: "{sandboxId}", with: try Client.encodePath(sandboxId))

        let apiParams: [String: Any?] = [
            "status": status
        ]

        let apiHeaders: [String: String] = [
            "X-Appwrite-Project": client.config["project"] ?? "",
            "content-type": "application/json",
            "accept": "application/json",
        ]

        let converter: (Any) throws -> AppwriteModels.Sandbox = { response in
            return AppwriteModels.Sandbox.from(map: response as! [String: Any])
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
