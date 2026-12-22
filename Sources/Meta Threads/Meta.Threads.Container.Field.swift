extension Meta.Threads.Container {
    @frozen public enum Field: String, Hashable, CaseIterable {
        case id
        case status
        case reason = "error_message"
    }
}
