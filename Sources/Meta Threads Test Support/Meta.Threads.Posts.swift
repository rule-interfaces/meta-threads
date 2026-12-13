public import Meta_Threads

extension Meta.Threads.Posts {
    public static func holding(_ posts: [Meta.Threads.Post]) -> Self {
        Self(retrieve: { input throws(Meta.Threads.Failure) in
            guard let post = posts.first(where: { $0.id == input.id }) else { throw .missing }
            return post
        })
    }
}
