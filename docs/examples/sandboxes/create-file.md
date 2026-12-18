```swift
import Appwrite

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID
    .setKey("<YOUR_API_KEY>") // Your secret API key

let sandboxes = Sandboxes(client)

let sandboxFile = try await sandboxes.createFile(
    sandboxId: "<SANDBOX_ID>",
    path: "<PATH>",
    file: InputFile.fromPath("file.png")
)

```
