import Foundation

public enum AppError: LocalizedError, Equatable {
    case networkUnavailable
    case unauthorized
    case serverError(message: String)
    case decodingError
    case validation(message: String)
    case unknown

    public var errorDescription: String? {
        switch self {
        case .networkUnavailable:
            return "Network unavailable"
        case .unauthorized:
            return "Unauthorized"
        case .serverError(let message):
            return message
        case .decodingError:
            return "Unable to decode server response"
        case .validation(let message):
            return message
        case .unknown:
            return "Something went wrong"
        }
    }
}
