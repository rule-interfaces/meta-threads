public import Meta_Threads

extension Meta.Threads.Post {
    public static func invented(_ number: Cardinal) -> Self {
        Self(id: ID("post_\(number)"), permalink: IETF.RFC.`3986`.URI(unchecked: "https://www.threads.com/@someone/post/\(number)"))
    }
}
