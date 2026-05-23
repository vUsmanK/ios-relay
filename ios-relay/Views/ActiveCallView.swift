import SwiftUI

struct ActiveCallView: View {
    @ObservedObject var wsService: WebSocketService
    @State private var callDuration = 0
    @State private var timer: Timer?
    @State private var isMuted = false
    @State private var isSpeaker = true

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 20) {
                HStack {
                    Text("Call Active")
                        .font(.headline)
                        .foregroundColor(.white)
                    Spacer()
                    Text(formatDuration(callDuration))
                        .font(.headline)
                        .foregroundColor(.green)
                }
                .padding()

                Spacer()

                VStack(spacing: 12) {
                    Image(systemName: "phone.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.green)

                    Text(wsService.currentCall?.phone_number ?? "Unknown")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("Connected")
                        .font(.caption)
                        .foregroundColor(.green)
                }

                Spacer()

                HStack(spacing: 20) {
                    VStack(spacing: 8) {
                        Button(action: {
                            isMuted.toggle()
                        }) {
                            Image(systemName: isMuted ? "mic.slash.fill" : "mic.fill")
                                .font(.title)
                                .frame(width: 50, height: 50)
                                .background(isMuted ? Color.red : Color.gray)
                                .foregroundColor(.white)
                                .clipShape(Circle())
                        }
                        Text(isMuted ? "Muted" : "Mute")
                            .font(.caption)
                            .foregroundColor(.white)
                    }

                    VStack(spacing: 8) {
                        Button(action: {
                            isSpeaker.toggle()
                        }) {
                            Image(systemName: isSpeaker ? "speaker.wave.2.fill" : "speaker.fill")
                                .font(.title)
                                .frame(width: 50, height: 50)
                                .background(Color.gray)
                                .foregroundColor(.white)
                                .clipShape(Circle())
                        }
                        Text(isSpeaker ? "Speaker" : "Earpiece")
                            .font(.caption)
                            .foregroundColor(.white)
                    }

                    VStack(spacing: 8) {
                        Button(action: {
                            wsService.sendEndCallCommand()
                        }) {
                            Image(systemName: "phone.down.fill")
                                .font(.title)
                                .frame(width: 50, height: 50)
                                .background(Color.red)
                                .foregroundColor(.white)
                                .clipShape(Circle())
                        }
                        Text("End Call")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                }
                .padding(.bottom, 40)
            }
            .padding()
        }
        .onAppear {
            startTimer()
        }
        .onDisappear {
            stopTimer()
        }
    }

    private func startTimer() {
        callDuration = 0
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            callDuration += 1
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    private func formatDuration(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d", minutes, secs)
    }
}

#Preview {
    ActiveCallView(wsService: WebSocketService())
}
