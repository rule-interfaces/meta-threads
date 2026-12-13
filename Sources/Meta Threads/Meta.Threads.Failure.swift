public import IETF_RFC_9110

extension Meta.Threads {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(Meta.Threads.Error, IETF.RFC.`9110`.Status)
        case missing
        case unreachable
        case unreadable
    }
}

extension Meta.Threads.Failure {
    public static func found<Value>(_ read: () async throws(Meta.Threads.Failure) -> Value) async throws(Meta.Threads.Failure) -> Value? {
        do {
            return try await read()
        } catch .missing {
            return nil
        }
    }
}
