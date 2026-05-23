# MacinCloud 1-Hour Test Session Checklist

## Pre-Test (5 minutes)

- [ ] Both devices on same WiFi network
- [ ] Android app running with "WebSocket Server: Online" showing
- [ ] iPhone physically connected (simulator or real device)
- [ ] Xcode project created and all Swift files added
- [ ] Build successful (Cmd+B)
- [ ] App ready to run (Cmd+R)

---

## Test 1: Connection (5 minutes)

**Goal:** Verify iOS connects to Android server

- [ ] Launch iOS app
- [ ] Check for green dot at top of screen
- [ ] Status shows "Connected" (not "Disconnected")
- [ ] Check Android UI: client count should increase by 1
- [ ] Screenshot the connection status if possible

**If fails:** Check:
- WiFi is same on both devices
- Android WebSocket server is running
- IP address is correct (192.168.1.3)

---

## Test 2: Incoming Call (10 minutes)

**Goal:** Make a call on Android, see it on iOS

**Steps:**
1. [ ] Make an outgoing call from another phone to the Android phone (or call a friend)
2. Watch iOS app for incoming call notification
3. [ ] Full-screen call view appears on iOS
4. [ ] Phone number displays correctly
5. [ ] "Answer" and "Reject" buttons visible
6. [ ] Take screenshot of incoming call screen

**If fails:** Check Android call logs show incoming call

---

## Test 3: Answer Call (5 minutes)

**Goal:** Tap "Answer" on iOS → Android answers

**Steps:**
1. [ ] Make another incoming call to Android
2. [ ] Wait for iOS to show incoming call UI
3. [ ] Tap "Answer" button on iOS
4. [ ] Check Android phone: call should be answered
5. [ ] Listen for call audio (if possible)
6. [ ] End the call normally on Android phone

**If fails:** Check Android Logcat for "acceptRingingCall" messages

---

## Test 4: Reject Call (5 minutes)

**Goal:** Tap "Reject" on iOS → Android rejects

**Steps:**
1. [ ] Make another incoming call to Android
2. [ ] Wait for iOS to show incoming call UI
3. [ ] Tap "Reject" button on iOS
4. [ ] Check Android phone: call should be declined
5. [ ] Verify caller doesn't get through

**If fails:** Check Android Logcat for "endCall" messages

---

## Test 5: End Active Call (5 minutes)

**Goal:** Answer on iOS, then end on iOS

**Steps:**
1. [ ] Make a call to Android
2. [ ] Answer on iOS (taps Answer button)
3. [ ] Verify call is active (check Android phone)
4. [ ] Tap "End Call" button on iOS
5. [ ] Verify call disconnects on both devices

**If fails:** Check that ActiveCallView displays correctly

---

## Test 6: SMS Display (5 minutes)

**Goal:** Send SMS to Android, see it on iOS

**Steps:**
1. [ ] Send a text message to the Android phone from any number
2. [ ] Check iOS app "Messages" tab
3. [ ] [ ] SMS appears in the list
4. [ ] [ ] Sender phone number shows correctly
5. [ ] [ ] Message body displays correctly
6. [ ] [ ] Timestamp is correct

**If fails:** Check Android logs for SMS received

---

## Test 7: Call History (5 minutes)

**Goal:** Verify all calls logged

**Steps:**
1. [ ] Tap "Calls" tab on iOS
2. [ ] Verify all previous test calls appear in list
3. [ ] Phone numbers displayed
4. [ ] States shown (RINGING, OFFHOOK, IDLE)
5. [ ] Timestamps correct

**If fails:** Check iOS console for parsing errors

---

## Test 8: Reconnection (5 minutes)

**Goal:** WiFi drops, then reconnects

**Steps:**
1. [ ] Leave WiFi connected and app running
2. [ ] Make a call on Android
3. [ ] Verify iOS still receives it
4. [ ] Disable WiFi on iPhone for 5 seconds
5. [ ] Re-enable WiFi
6. [ ] Check iOS shows "Connected" again
7. [ ] Make another call to verify recovery

**If fails:** Check connection status text updates

---

## Test 9: Multiple Calls (5 minutes)

**Goal:** Rapid-fire call testing

**Steps:**
1. [ ] Make 3-4 consecutive calls
2. [ ] Answer one, reject one, end one normally
3. [ ] Verify iOS handles all without crashing
4. [ ] Check call history shows all

**If fails:** Check for memory leaks or crashes in Xcode console

---

## Test 10: Error Scenarios (5 minutes)

**Steps:**
1. [ ] Change server IP to wrong address
2. [ ] Verify iOS shows "Disconnected" 
3. [ ] Change back to correct IP (192.168.1.3)
4. [ ] Verify iOS reconnects automatically
5. [ ] Stop Android server
6. [ ] Verify iOS attempts reconnect (shows "Disconnected - Retrying...")
7. [ ] Restart Android server
8. [ ] Verify iOS reconnects

---

## Final Verification

- [ ] No crashes during entire session
- [ ] All core features (answer/reject/end call) working
- [ ] SMS displays correctly
- [ ] Call history accurate
- [ ] Connection recovers after WiFi drop
- [ ] All logs/console output reasonable (no errors)

---

## Notes for Troubleshooting

**Connection issues:**
- Check both devices on same WiFi network
- Verify Android IP hasn't changed (check router)
- Look at Xcode console for "WebSocket error" messages

**Command issues (Answer/Reject not working):**
- Check Android Logcat for "acceptRingingCall" or "endCall"
- Ensure Android has proper permissions (already declared in manifest)
- Note: Some Android versions require special permissions for call control

**SMS not showing:**
- Verify Android app received SMS (check SMS Receiver logs)
- Check iOS console for JSON parsing errors
- Resend SMS and watch iOS app real-time

---

## Time Allocation Summary

| Test | Time |
|------|------|
| Pre-Test | 5 min |
| Connection | 5 min |
| Incoming Call | 10 min |
| Answer | 5 min |
| Reject | 5 min |
| End Call | 5 min |
| SMS | 5 min |
| Call History | 5 min |
| Reconnect | 5 min |
| Multiple Calls | 5 min |
| Error Scenarios | 5 min |
| **TOTAL** | **60 min** |

---

Good luck! Focus on the core features: **connect → receive call → answer/reject**. Everything else is bonus.
