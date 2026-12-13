import Meta_Threads

extension Meta.Threads.Error {
    static var grant: Self { Self(message: "Unsupported grant_type", type: "OAuthException", code: 100) }
}
