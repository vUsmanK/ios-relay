import SwiftUI

struct IncomingCallView: View {
    @ObservedObject var wsService: WebSocketService
    @State private var isAnimating = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 20) {
                Spacer()

                VStack(spacing: 12) {
                    Image(systemName: "phone.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.green)
                        .scaleEffect(isAnimating ? 1.1 : 1.0)
                        .animation(.easeInOut(duration: 0.5).repeatForever(autoreverses: true), value: isAnimating)
                        .onAppear {
                            isAnimating = true
                        }

                    Text("Incoming Call")
                        .font(.title2)
                        .foregroundColor(.white)

                    Text(wsService.currentCall?.phone_number ?? "Unknown")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }

                Spacer()

                HStack(spacing: 40) {
                    VStack(spacing: 8) {
                        Button(action: {
                            wsService.sendRejectCommand()
                        }) {
                            Image(systemName: "phone.down.fill")
                                .font(.title)
                                .frame(width: 60, height: 60)
                                .background(Color.red)
                                .foregroundColor(.white)
                                .clipShape(Circle())
                        }
                        Text("Reject")
                            .font(.caption)
                            .foregroundColor(.white)
                    }

                    VStack(spacing: 8) {
                        Button(action: {
                            wsService.sendAnswerCommand()
                        }) {
                            Image(systemName: "phone.fill")
                                .font(.title)
                                .frame(width: 60, height: 60)
                                .background(Color.green)
                                .foregroundColor(.white)
                                .clipShape(Circle())
                        }
                        Text("Answer")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                }
                .padding(.bottom, 40)
            }
            .padding()
        }
    }
}

#Preview {
    IncomingCallView(wsService: WebSocketService())
}
