public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Meta.Threads.Containers.Retrieve: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        Meta.Threads.version
        \.id
        HTTP.Query.Field<Meta.Threads.Fields<Meta.Threads.Container.Field>>("fields")
        HTTP.Bearer()
    }
}
