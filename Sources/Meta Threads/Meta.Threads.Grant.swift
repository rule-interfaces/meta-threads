import Coder_Macros
public import Form
public import Form_Macros
import Product_Macro

extension Meta.Threads {
    @Form
    @Memberwise
    @frozen public struct Grant: Form.Coded, Hashable {
        @Named("client_id")
        public var client: String? = nil
        @Named("client_secret")
        public var secret: String? = nil
        public var code: String?
        @Named("grant_type")
        public var kind: Kind
        @Named("redirect_uri")
        public var redirect: IETF.RFC.`3986`.URI? = nil
        @Named("access_token")
        public var token: String? = nil
    }
}

extension Meta.Threads.Grant {
    public static func code(_ code: String, redirect: IETF.RFC.`3986`.URI, credential: Meta.Threads.Credential) -> Self {
        let code = code.hasSuffix("#_") ? String(code.dropLast(2)) : code
        return Self(client: credential.id, secret: credential.secret, code: code, kind: .code, redirect: redirect)
    }

    public static func exchange(_ token: String, credential: Meta.Threads.Credential) -> Self {
        Self(secret: credential.secret, kind: .exchange, token: token)
    }

    public static func refresh(_ token: String) -> Self {
        Self(kind: .refresh, token: token)
    }
}
