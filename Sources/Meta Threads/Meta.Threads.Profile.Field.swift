extension Meta.Threads.Profile {
    @frozen public enum Field: String, Hashable, Sendable, CaseIterable {
        case id
        case username
    }
}
