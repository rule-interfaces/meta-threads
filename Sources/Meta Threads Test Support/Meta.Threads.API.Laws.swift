public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import Interface
public import Meta_Threads

extension Meta.Threads.API {
    @frozen
    public enum Laws {}
}

extension Meta.Threads.API.Laws {
    public static func reads(_ call: Meta.Threads.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Meta.Threads.API.router)
    }

    public static func answers<Head: HTTP.Answered>(
        _ operation: Head.Type,
        _ input: Head.Input,
        at path: Interface.Path<Meta.Threads.API, Head.Owner>,
        as implementation: Meta.Threads.API
    ) async -> Bool
    where Head.Input: Copyable, Head.Output: Equatable & Copyable, Head.Failure: Equatable {
        await HTTP.Law.answers(operation, input, at: path, as: implementation)
    }
}
