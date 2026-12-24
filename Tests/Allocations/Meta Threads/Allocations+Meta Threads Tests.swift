#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Meta_Threads
    import Testing

    extension Allocations {
        // CEILING: The address holds its text and the parts of the URI read from it; the form writes that
        // text field by field, each name and value percent encoded.
        @Test
        func `Meta.Threads.Consent.address by hand`() {
            let consent = Meta.Threads.Consent(
                client: "a",
                redirect: IETF.RFC.`3986`.URI(unchecked: "a"),
                scope: "a",
                response: "a",
                state: "a"
            )
            Self.record("Meta.Threads.Consent.address", expected: 22) { do { Benchmark.consume(try consent.address) } catch {} }
        }

        // CEILING: An answer holds its body and headers, written through the text the JSON coder fills.
        @Test
        func `Meta.Threads.Failure.Refusal by hand`() {
            var response: HTTP.Router.Response = IETF.RFC.`9110`.Message.Response<[Byte]>.blank
            Self.record("Meta.Threads.Failure.Refusal.serialize(_:into:)", expected: 5) {
                do { Benchmark.consume(try Meta.Threads.Failure.Refusal().serialize(.missing, into: &response)) } catch {}
            }
        }

        @Test
        func `Meta.Threads.Containers.Create.route by hand`() {
            Self.record("Meta.Threads.Containers.Create.route", expected: 3) {
                Benchmark.consume(Meta.Threads.Containers.Create.route)
            }
        }

        @Test
        func `Meta.Threads.Containers.Publish.route by hand`() {
            Self.record("Meta.Threads.Containers.Publish.route", expected: 3) {
                Benchmark.consume(Meta.Threads.Containers.Publish.route)
            }
        }

        @Test
        func `Meta.Threads.Containers.Retrieve.route by hand`() {
            Self.record("Meta.Threads.Containers.Retrieve.route", expected: 2) {
                Benchmark.consume(Meta.Threads.Containers.Retrieve.route)
            }
        }

        @Test
        func `Meta.Threads.Posts.Retrieve.route by hand`() {
            Self.record("Meta.Threads.Posts.Retrieve.route", expected: 2) {
                Benchmark.consume(Meta.Threads.Posts.Retrieve.route)
            }
        }

        @Test
        func `Meta.Threads.Profiles.Me.route by hand`() {
            Self.record("Meta.Threads.Profiles.Me.route", expected: 3) {
                Benchmark.consume(Meta.Threads.Profiles.Me.route)
            }
        }

        @Test
        func `Meta.Threads.Tokens.Exchange.route by hand`() {
            Self.record("Meta.Threads.Tokens.Exchange.route", expected: 2) {
                Benchmark.consume(Meta.Threads.Tokens.Exchange.route)
            }
        }

        @Test
        func `Meta.Threads.Tokens.Refresh.route by hand`() {
            Self.record("Meta.Threads.Tokens.Refresh.route", expected: 2) {
                Benchmark.consume(Meta.Threads.Tokens.Refresh.route)
            }
        }

        @Test
        func `Meta.Threads.Tokens.Token.route by hand`() {
            Self.record("Meta.Threads.Tokens.Token.route", expected: 2) {
                Benchmark.consume(Meta.Threads.Tokens.Token.route)
            }
        }
    }
#endif
