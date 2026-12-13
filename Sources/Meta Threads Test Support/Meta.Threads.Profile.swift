public import Meta_Threads

extension Meta.Threads.Profile {
    public static func invented(_ number: Cardinal) -> Self {
        Self(id: ID("profile_\(number)"), username: "someone\(number)")
    }
}
