public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Meta.Threads.Containers.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        Meta.Threads.version
        \.profile
        "threads"
        HTTP.Body.form(Meta.Threads.Container.Create.self)
        HTTP.Bearer()
    }
}
