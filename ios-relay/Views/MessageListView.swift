import SwiftUI

struct MessageListView: View {
    @ObservedObject var wsService: WebSocketService

    var body: some View {
        NavigationView {
            VStack {
                if wsService.messages.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "message.fill")
                            .font(.system(size: 50))
                            .foregroundColor(.gray)
                        Text("No Messages")
                            .font(.headline)
                            .foregroundColor(.gray)
                    }
                    .frame(maxHeight: .infinity, alignment: .center)
                } else {
                    List(wsService.messages) { message in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(message.sender)
                                    .font(.headline)
                                    .fontWeight(.bold)
                                Spacer()
                                Text(message.timestamp)
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            Text(message.body)
                                .font(.body)
                                .foregroundColor(.primary)
                                .lineLimit(2)
                        }
                        .padding(.vertical, 8)
                    }
                }
            }
            .navigationTitle("Messages")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    MessageListView(wsService: WebSocketService())
}
