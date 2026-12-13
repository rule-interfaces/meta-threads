public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Meta.Threads.Tokens.Refresh: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "refresh_access_token"
        HTTP.Query.form(Meta.Threads.Grant.self)
    }
}
