import Foundation

struct SMSEvent: Codable, Identifiable {
    let id: UUID = UUID()
    let type: String // "sms"
    let sender: String
    let body: String
    let timestamp: String

    enum CodingKeys: String, CodingKey {
        case type
        case sender
        case body
        case timestamp
    }
}
