public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Threads {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func token(_ grant: Meta.Threads.Grant) async throws(Meta.Threads.Failure) -> Meta.Threads.Token

            func exchange(_ grant: Meta.Threads.Grant) async throws(Meta.Threads.Failure) -> Meta.Threads.Token

            func refresh(_ grant: Meta.Threads.Grant) async throws(Meta.Threads.Failure) -> Meta.Threads.Token
        }
    }
}

extension Meta.Threads.Tokens: HTTP.Interface {}
