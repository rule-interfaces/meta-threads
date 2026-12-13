public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Meta.Threads.Containers.Publish: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        Meta.Threads.version
        \.profile
        "threads_publish"
        HTTP.Body.form(Meta.Threads.Creation<Meta.Threads.Container.ID>.self)
        HTTP.Bearer()
    }
}
