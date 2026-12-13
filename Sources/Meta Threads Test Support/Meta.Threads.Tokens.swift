import IETF_RFC_9110
public import Meta_Threads

extension Meta.Threads.Tokens {
    public static var invented: Self {
        Self(
            token: { input throws(Meta.Threads.Failure) in
                guard input.grant.kind == .code, let code = input.grant.code else { throw .refused(.grant, .badRequest) }
                return Meta.Threads.Token(access: "short-" + code, type: "bearer", lifetime: 3_600)
            },
            exchange: { input throws(Meta.Threads.Failure) in
                guard input.grant.kind == .exchange, let token = input.grant.token else { throw .refused(.grant, .badRequest) }
                return Meta.Threads.Token(access: "long-" + token, type: "bearer", lifetime: 5_184_000)
            },
            refresh: { input throws(Meta.Threads.Failure) in
                guard input.grant.kind == .refresh, let token = input.grant.token else { throw .refused(.grant, .badRequest) }
                return Meta.Threads.Token(access: "renewed-" + token, type: "bearer", lifetime: 5_184_000)
            }
        )
    }
}
