#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Meta_Threads
    import Meta_Threads_HTTP_Client
    import Testing

    extension Allocations {
        // CEILING: The client holds its origin, a URI read from text, and the closures that send through it.
        @Test
        func `Meta.Threads.client(over:) by hand`() {
            let client = HTTP.Client(
                send: { _ in IETF.RFC.`9110`.Message.Response<[Byte]>.blank },
                streaming: HTTP.Client.Streaming(send: { _ in IETF.RFC.`9110`.Message.Response<HTTP.Client.Body>.blank })
            )
            Self.record("Meta.Threads.client(over:)", expected: 4) { Benchmark.consume(Meta.Threads.client(over: client)) }
        }
    }
#endif
