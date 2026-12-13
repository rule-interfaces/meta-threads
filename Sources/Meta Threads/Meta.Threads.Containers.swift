public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Threads {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Containers: Containers.Interface, Sendable {
        public protocol Interface {
            func create(
                profile: Meta.Threads.Profile.ID,
                _ container: Meta.Threads.Container.Create,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Threads.Failure) -> Meta.Threads.Reference<Meta.Threads.Container.ID>

            func retrieve(
                id: Meta.Threads.Container.ID,
                fields: Meta.Threads.Fields<Meta.Threads.Container.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Threads.Failure) -> Meta.Threads.Container

            func publish(
                profile: Meta.Threads.Profile.ID,
                _ creation: Meta.Threads.Creation<Meta.Threads.Container.ID>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Threads.Failure) -> Meta.Threads.Reference<Meta.Threads.Post.ID>
        }
    }
}

extension Meta.Threads.Containers: HTTP.Interface {}
