public import Form

extension Meta.Threads.Grant {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case code = "authorization_code"
        case exchange = "th_exchange_token"
        case refresh = "th_refresh_token"
    }
}

extension Meta.Threads.Grant.Kind: Form.Coded {}
