# Meridian 0.1

Meridian simulates a point in memory for this app alone. It never writes to iOS Location Services and does not change Snapchat. It needs no GPS permission or VPN. Reset clears the simulated point and centers the map on Amsterdam. The starting pin is an example, not your actual location.

## Try it on Windows

Extract the ZIP and open Preview.html in a browser. Choose New York and press Simulate here. Select Tokyo. The pin moves but the active coordinates stay in New York until you apply again. Reset clears them. The preview sends the selected coordinates to OpenStreetMap for the embedded online map. Use example coordinates if you prefer. The preview uses fields and presets. Tap-to-select and satellite view are in the native Apple Maps app only.

## Build the iPhone app from Windows

1. Create an empty private GitHub repository. Upload the extracted project contents with project.yml at the repository root. Include .github/workflows/build.yml. If the browser skips the hidden directory, use GitHub's Add file > Create new file and enter .github/workflows/build.yml as the filename, then paste the included workflow contents.
2. On the default branch open Actions > Build Meridian > Run workflow. Check your account's macOS runner allowance before starting. The job runs the Swift model tests, generates an Xcode project with XcodeGen, and builds for a physical iPhone.
3. After a successful run download the Meridian-unsigned artifact and extract it. The IPA inside is unsigned. It requires separate signing with your own Apple development identity and a matching device provisioning profile before installation. Signing and renewals are outside this prototype. Do not upload Apple credentials to the repository.
4. On a signed build, tap a map location, tap Simulate here, select a second point, and tap the active readout to return. Test decimal commas, negative longitude, invalid latitude 91 and Reset.

To build locally on macOS, install Xcode and XcodeGen, run xcodegen generate from this folder, and open Meridian.xcodeproj. Choose a unique bundle ID and your development team for device signing.

The optional Windows logic check uses Node.js and runs with node Tests/preview.cjs. It mocks browser controls and does not load map tiles.
