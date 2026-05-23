# iOS Relay App - Phase 3a Setup Guide

## Overview
This is the iOS client app for the Android relay system. It connects to the Android WebSocket server and displays incoming calls/SMS with answer/reject controls.

**Status:** Phase 3a - WebSocket client + call UI (no audio yet)

## Project Structure

```
ios-relay/
├── ios-relay/
│   ├── App.swift                    # Entry point
│   ├── Models/
│   │   ├── CallEvent.swift          # Call event model
│   │   └── SMSEvent.swift           # SMS event model
│   ├── Services/
│   │   └── WebSocketService.swift   # WebSocket client (connects to Android)
│   └── Views/
│       ├── ContentView.swift        # Main container view
│       ├── IncomingCallView.swift   # Full-screen incoming call UI
│       ├── ActiveCallView.swift     # During-call UI (mute, speaker, end)
│       └── MessageListView.swift    # SMS message list
├── Podfile                          # CocoaPods dependencies (optional for Phase 3a)
└── README.md                        # This file
```

## Setup Instructions (Monday on Mac)

### Step 1: Create Xcode Project

1. Open Xcode
2. Create a new iOS App project:
   - **Product Name:** `ios-relay`
   - **Team:** (select your team or skip)
   - **Organization Identifier:** `com.relay`
   - **Interface:** SwiftUI
   - **Language:** Swift
3. Save it to a folder (e.g., `~/Projects/`)

### Step 2: Add Swift Files

1. Copy all `.swift` files from this directory into the Xcode project:
   - `App.swift` → replace the generated one
   - `Models/` → create Models group, add files
   - `Services/` → create Services group, add files
   - `Views/` → create Views group, add files

2. In Xcode:
   - Right-click the project → Add Files to "ios-relay"
   - Select all `.swift` files
   - Ensure "Copy items if needed" is checked

### Step 3: Configure Build Settings

1. Select the project in Xcode
2. Select the "ios-relay" target
3. Go to **Build Settings**
4. Search for "Minimum Deployments"
5. Set to **iOS 14.0** (or higher)

### Step 4: Update WebSocket Server URL (if needed)

In `ContentView.swift` or when creating `WebSocketService`:
- Default: `ws://192.168.1.3:8080`
- Update this IP if your Android phone's local network IP is different
- To find Android IP: Check your router's connected devices list

### Step 5: Build and Run

1. Select a simulator or real iPhone device in Xcode
2. Press **Cmd + B** to build
3. Press **Cmd + R** to run

### Step 6: Test

1. **Prerequisites:**
   - Android app running on your phone with WebSocket server active
   - Both devices on same WiFi network
   - Check Android UI shows "WebSocket Server: Online"

2. **Test connection:**
   - Launch iOS app
   - You should see green dot and "Connected" status at top
   - If it says "Disconnected", check:
     - WiFi network is same for both devices
     - Android app WebSocket server is running
     - Firewall isn't blocking port 8080

3. **Test incoming call:**
   - Make a call to your Android phone
   - iOS should display full-screen incoming call UI with "Answer" and "Reject" buttons
   - Tap Answer → Android phone should accept the call
   - Tap Reject → Android phone should decline the call

4. **Test SMS:**
   - Send an SMS to your Android phone
   - iOS should display the message in "Messages" tab
   - Check sender phone number and message body display correctly

5. **Test call history:**
   - Tap "Calls" tab to see all incoming calls
   - Shows phone number, state (RINGING/OFFHOOK/IDLE), and timestamp

## Phase 3a Features (Implemented)

✅ WebSocket connection to Android server
✅ Receive call_state events (RINGING, OFFHOOK, IDLE)
✅ Receive SMS events
✅ Full-screen incoming call view with Answer/Reject buttons
✅ Active call view (during call)
✅ Message list view
✅ Call history view
✅ Connection status indicator
✅ Send answer/reject/end_call commands to Android

## Phase 3b Features (Not Yet Implemented)

⏳ Audio capture from iPhone microphone
⏳ Audio playback to iPhone speaker
⏳ Bidirectional audio streaming via WebSocket
⏳ Mute/Unmute toggle (UI exists, no backend)
⏳ Speaker/Earpiece toggle (UI exists, no backend)
⏳ Call duration timer (UI exists, no backend)
⏳ SMS reply functionality

## Troubleshooting

### "Disconnected" status persists
- Ensure Android WebSocket server is running (check Android UI)
- Verify both devices are on same WiFi
- Check Android IP address hasn't changed (WiFi might reassign it)
- Try restarting both apps

### Can't see incoming calls on iOS
- Make sure you're connected (green dot showing)
- Check Android call logs to confirm calls are being detected
- Try making multiple calls to test

### Build errors about "missing dependencies"
- For Phase 3a, all dependencies are built-in (no CocoaPods needed)
- If you see WebSocket errors, ensure URLSessionWebSocket import exists

### Slow connection or lag
- Normal for WiFi on local network
- Check WiFi signal strength on both devices
- Move devices closer to router

## Next Steps (Phase 3b - Audio Relay)

When ready to implement audio:

1. Add WebRTC dependencies via CocoaPods:
   - Uncomment lines in Podfile
   - Run `pod install`

2. Implement AudioService.swift:
   - Microphone capture using AVAudioEngine
   - Speaker playback
   - Real-time audio frame transmission

3. Modify Android WebSocketRelayService:
   - Add AudioRecord for capturing call audio
   - Stream audio frames to connected iOS clients
   - Receive audio frames from iOS and route to call

## Contact / Questions

If issues arise on Monday, check:
- Both devices' IP addresses are correct
- Network connectivity
- Android app logs (in Android Studio logcat)
- iOS app console output (in Xcode debugger)
