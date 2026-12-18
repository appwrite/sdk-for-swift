```swift
import Appwrite

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID
    .setKey("<YOUR_API_KEY>") // Your secret API key

let sandboxes = Sandboxes(client)

let sandboxProcess = try await sandboxes.createProcess(
    sandboxId: "<SANDBOX_ID>",
    command: "<COMMAND>", // optional
    pty: false, // optional
    cols: 1, // optional
    rows: 1 // optional
)

```
