public import Form

extension Meta.Threads.Container.Create {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case text = "TEXT"
        case video = "VIDEO"
    }
}

extension Meta.Threads.Container.Create.Kind: Form.Coded {}
