public import HTTP
public import HTTP_Router
import HTTP_Router_Interface
public import Meta_Threads

extension Meta.Threads.API {
    public static func holding(profile: Meta.Threads.Profile, posts: [Meta.Threads.Post] = []) -> Self {
        Self(tokens: .invented, profiles: .holding(profile), containers: .invented, posts: .holding(posts))
    }

    public static func served(_ api: Meta.Threads.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
