public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Threads {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var tokens: Meta.Threads.Tokens { get }
            var profiles: Meta.Threads.Profiles { get }
            var containers: Meta.Threads.Containers { get }
            var posts: Meta.Threads.Posts { get }
        }
    }
}

extension Meta.Threads.API: HTTP.Interface {}
