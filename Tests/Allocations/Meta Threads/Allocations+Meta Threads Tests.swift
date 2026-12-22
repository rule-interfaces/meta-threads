#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import Meta_Threads
    import Testing

    extension Allocations {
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
