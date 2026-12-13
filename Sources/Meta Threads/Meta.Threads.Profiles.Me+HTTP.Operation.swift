public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Meta.Threads.Profiles.Me: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        Meta.Threads.version
        "me"
        HTTP.Query.Field<Meta.Threads.Fields<Meta.Threads.Profile.Field>>("fields")
        HTTP.Bearer()
    }
}
