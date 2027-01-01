#if HTTPClient
    import Meta_Threads_HTTP_Client
    import Meta_Threads_Test_Support
    import Meta_Threads
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Standard_Library_Extensions_Test_Support
    import Testing

    extension Meta.Threads.Credential {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension Meta.Threads.Credential.Test.Integration {
        @Test(.hang)
        func `the Threads client sends each call to graph.threads.com`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = Meta.Threads.API.served(.holding(profile: .invented(1)))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let threads = Meta.Threads.API(over: Meta.Threads.client(over: network))

            #expect(try await threads.tokens.refresh(.refresh("long")).access == "renewed-long")
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://graph.threads.com/refresh_access_token?grant_type=th_refresh_token&access_token=long")
        }
    }
#endif
