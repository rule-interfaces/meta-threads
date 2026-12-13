public import Meta_Threads

extension Meta.Threads.Containers {
    public static var invented: Self {
        Self(
            create: { input throws(Meta.Threads.Failure) in
                Meta.Threads.Reference(id: Meta.Threads.Container.ID("container_" + input.profile.description))
            },
            retrieve: { input throws(Meta.Threads.Failure) in
                Meta.Threads.Container(id: input.id, status: "FINISHED")
            },
            publish: { input throws(Meta.Threads.Failure) in
                Meta.Threads.Reference(id: Meta.Threads.Post.ID("post_" + input.creation.container.description))
            }
        )
    }
}
