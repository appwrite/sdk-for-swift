```swift
import Appwrite

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID
    .setSession("") // The user session to authenticate with

let avatars = Avatars(client)

let account = try await avatars.updatePhoto(
    file: InputFile.fromPath("file.png"),
    userId: "<USER_ID>" // optional
)

```
