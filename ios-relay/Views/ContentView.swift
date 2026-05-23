import SwiftUI

struct ContentView: View {
    @StateObject var wsService = WebSocketService(serverURL: "ws://192.168.1.3:8080")

    var body: some View {
        ZStack {
            if wsService.currentCall != nil && wsService.currentCall?.state == "RINGING" {
                IncomingCallView(wsService: wsService)
            } else if wsService.currentCall != nil && wsService.currentCall?.state == "OFFHOOK" {
                ActiveCallView(wsService: wsService)
            } else {
                VStack {
                    VStack(spacing: 12) {
                        HStack {
                            Circle()
                                .fill(wsService.isConnected ? Color.green : Color.red)
                                .frame(width: 12, height: 12)
                            Text(wsService.connectionStatus)
                                .font(.headline)
                            Spacer()
                        }
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                        .padding()

                        TabView {
                            MessageListView(wsService: wsService)
                                .tabItem {
                                    Label("Messages", systemImage: "message.fill")
                                }

                            CallHistoryView(wsService: wsService)
                                .tabItem {
                                    Label("Calls", systemImage: "phone.fill")
                                }
                        }
                    }
                }
            }
        }
        .onAppear {
            wsService.connect()
        }
        .onDisappear {
            wsService.disconnect()
        }
    }
}

struct CallHistoryView: View {
    @ObservedObject var wsService: WebSocketService

    var body: some View {
        NavigationView {
            VStack {
                if wsService.allCalls.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "phone.fill")
                            .font(.system(size: 50))
                            .foregroundColor(.gray)
                        Text("No Calls")
                            .font(.headline)
                            .foregroundColor(.gray)
                    }
                    .frame(maxHeight: .infinity, alignment: .center)
                } else {
                    List(wsService.allCalls) { call in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(call.phone_number.isEmpty ? "Unknown" : call.phone_number)
                                    .font(.headline)
                                    .fontWeight(.bold)
                                Spacer()
                                Text(call.timestamp)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            Text(call.displayState)
                                .font(.caption)
                                .foregroundColor(call.state == "RINGING" ? .blue : call.state == "OFFHOOK" ? .green : .gray)
                        }
                        .padding(.vertical, 8)
                    }
                }
            }
            .navigationTitle("Call History")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
