import Foundation

struct CallEvent: Codable, Identifiable {
    let id: UUID = UUID()
    let type: String // "call_state"
    let state: String // "RINGING", "OFFHOOK", "IDLE"
    let phone_number: String
    let timestamp: String

    enum CodingKeys: String, CodingKey {
        case type
        case state
        case phone_number
        case timestamp
    }

    var displayState: String {
        switch state {
        case "RINGING":
            return "Incoming Call"
        case "OFFHOOK":
            return "Call Active"
        case "IDLE":
            return "Call Ended"
        default:
            return state
        }
    }
}
