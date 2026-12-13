public import JSON
public import JSON_Macros

extension Meta.Threads.Error {
    @Coded
    @frozen public struct Envelope: JSON.Coded, Hashable, Sendable {
        public var error: Meta.Threads.Error

        public init(error: Meta.Threads.Error) {
            self.error = error
        }
    }
}
