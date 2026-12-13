public import Form
public import JSON

extension Meta.Threads.Container {
    @frozen public struct ID: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Meta.Threads.Container.ID: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Meta.Threads.Container.ID: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Meta.Threads.Container.ID: JSON.Coded, Form.Coded {}
