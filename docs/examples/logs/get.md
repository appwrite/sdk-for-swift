```swift
import Appwrite

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID
    .setKey("<YOUR_API_KEY>") // Your secret API key

let logs = Logs(client)

let runtimeLog = try await logs.get(
    logId: "<LOG_ID>",
    resourceType: "functions",
    resourceId: "<RESOURCE_ID>"
)

```
