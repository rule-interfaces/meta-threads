public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Meta.Threads {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Profiles: Profiles.Interface, Sendable {
        public protocol Interface {
            func me(
                fields: Meta.Threads.Fields<Meta.Threads.Profile.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Meta.Threads.Failure) -> Meta.Threads.Profile
        }
    }
}

extension Meta.Threads.Profiles: HTTP.Interface {}
