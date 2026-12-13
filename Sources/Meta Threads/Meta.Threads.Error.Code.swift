public import JSON

extension Meta.Threads.Error {
    @frozen public struct Code: JSON.Coded, RawRepresentable, ExpressibleByIntegerLiteral, Hashable, Sendable {
        public var rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }

        public init(integerLiteral value: Int) {
            self.rawValue = value
        }
    }
}

extension Meta.Threads.Error.Code: CustomStringConvertible {
    public var description: String { rawValue.description }
}
