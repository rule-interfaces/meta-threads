public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Threads {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Posts: Posts.Interface, Sendable {
        public protocol Interface {
            func retrieve(
                id: Meta.Threads.Post.ID,
                fields: Meta.Threads.Fields<Meta.Threads.Post.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Threads.Failure) -> Meta.Threads.Post
        }
    }
}

extension Meta.Threads.Posts: HTTP.Interface {}
