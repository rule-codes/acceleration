#if (os(macOS) || os(Linux)) && !DEBUG
    import Acceleration
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Tagged.*(_:_:) of an acceleration and a duration`() {
            let acceleration = Acceleration.amount(2.0)
            let duration = Time.Duration.seconds(3.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) {
                Benchmark.consume(acceleration * duration)
            }
        }

        @Test
        func `Tagged./(_:_:) of a velocity and a duration`() {
            let velocity = Velocity.amount(6.0)
            let duration = Time.Duration.seconds(3.0)
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) {
                Benchmark.consume(velocity / duration)
            }
        }
    }
#endif
