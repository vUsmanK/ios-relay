import Foundation
import Combine

class WebSocketService: NSObject, ObservableObject, URLSessionWebSocketDelegate {
    @Published var isConnected = false
    @Published var currentCall: CallEvent?
    @Published var messages: [SMSEvent] = []
    @Published var allCalls: [CallEvent] = []
    @Published var connectionStatus = "Disconnected"

    private var webSocket: URLSessionWebSocket?
    private var cancellables = Set<AnyCancellable>()
    private let serverURL: String
    private var receiveTask: URLSessionWebSocketTask.Message?
    private var reconnectTimer: Timer?
    private var isManuallyDisconnected = false

    init(serverURL: String = "ws://192.168.1.3:8080") {
        self.serverURL = serverURL
        super.init()
    }

    func connect() {
        guard !isConnected else { return }
        isManuallyDisconnected = false

        let url = URL(string: serverURL)!
        let session = URLSession(configuration: .default, delegate: self, delegateQueue: OperationQueue())
        webSocket = session.webSocketTask(with: url)
        webSocket?.resume()
        connectionStatus = "Connecting..."
        receiveMessages()
    }

    func disconnect() {
        isManuallyDisconnected = true
        webSocket?.cancel(with: .goingAway, reason: nil)
        isConnected = false
        connectionStatus = "Disconnected"
        reconnectTimer?.invalidate()
    }

    private func receiveMessages() {
        webSocket?.receive { [weak self] result in
            switch result {
            case .success(let message):
                self?.handleMessage(message)
                self?.receiveMessages()
            case .failure(let error):
                print("WebSocket error: \(error)")
                self?.isConnected = false
                self?.connectionStatus = "Disconnected - Retrying..."
                self?.attemptReconnect()
            }
        }
    }

    private func attemptReconnect() {
        guard !isManuallyDisconnected else { return }

        reconnectTimer?.invalidate()
        reconnectTimer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: false) { [weak self] _ in
            print("Attempting to reconnect...")
            self?.connect()
        }
    }

    private func handleMessage(_ message: URLSessionWebSocketTask.Message) {
        switch message {
        case .string(let text):
            parseJSONEvent(text)
        case .data(let data):
            print("Received binary data: \(data.count) bytes")
        @unknown default:
            break
        }
    }

    private func parseJSONEvent(_ json: String) {
        guard let data = json.data(using: .utf8) else { return }

        do {
            let dict = try JSONSerialization.jsonObject(with: data) as? [String: Any]
            guard let type = dict?["type"] as? String else { return }

            if type == "call_state" {
                let callEvent = try JSONDecoder().decode(CallEvent.self, from: data)
                DispatchQueue.main.async {
                    print("Call event received: \(callEvent.state)")
                    if callEvent.state == "RINGING" {
                        self.currentCall = callEvent
                        self.allCalls.insert(callEvent, at: 0)
                    } else if callEvent.state == "IDLE" {
                        self.currentCall = nil
                    } else if callEvent.state == "OFFHOOK" {
                        self.currentCall = callEvent
                    }
                }
            } else if type == "sms" {
                let smsEvent = try JSONDecoder().decode(SMSEvent.self, from: data)
                DispatchQueue.main.async {
                    print("SMS received from: \(smsEvent.sender)")
                    self.messages.insert(smsEvent, at: 0)
                }
            } else if type == "ping" {
                print("Ping received from server")
            }
        } catch {
            print("JSON parse error: \(error)")
        }
    }

    func sendAnswerCommand() {
        guard isConnected else {
            print("Not connected - cannot send answer command")
            return
        }
        print("Sending answer command...")
        let command: [String: Any] = [
            "type": "call_command",
            "action": "answer"
        ]
        sendCommand(command)
    }

    func sendRejectCommand() {
        guard isConnected else {
            print("Not connected - cannot send reject command")
            return
        }
        print("Sending reject command...")
        let command: [String: Any] = [
            "type": "call_command",
            "action": "reject"
        ]
        sendCommand(command)
    }

    func sendEndCallCommand() {
        guard isConnected else {
            print("Not connected - cannot send end call command")
            return
        }
        print("Sending end call command...")
        let command: [String: Any] = [
            "type": "call_command",
            "action": "end_call"
        ]
        sendCommand(command)
    }

    private func sendCommand(_ command: [String: Any]) {
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: command)
            let jsonString = String(data: jsonData, encoding: .utf8) ?? ""
            print("Sending: \(jsonString)")
            webSocket?.send(.string(jsonString)) { error in
                if let error = error {
                    print("Send error: \(error)")
                } else {
                    print("Command sent successfully")
                }
            }
        } catch {
            print("JSON serialization error: \(error)")
        }
    }

    // MARK: - URLSessionWebSocketDelegate
    func urlSession(_ session: URLSession, webSocketTask: URLSessionWebSocket, didOpenWithProtocol protocol: String?) {
        DispatchQueue.main.async {
            self.isConnected = true
            self.connectionStatus = "Connected"
            print("WebSocket connected successfully")
            self.reconnectTimer?.invalidate()
        }
    }

    func urlSession(_ session: URLSession, webSocketTask: URLSessionWebSocket, didCloseWith closeCode: URLSessionWebSocket.CloseCode, reason: Data?) {
        DispatchQueue.main.async {
            self.isConnected = false
            self.connectionStatus = "Disconnected"
            print("WebSocket closed")
            if !self.isManuallyDisconnected {
                self.attemptReconnect()
            }
        }
    }
}
