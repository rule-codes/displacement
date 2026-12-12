#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Displacement
    import Ordinal
    import Testing
    import Vector

    extension Allocations {
        static let displacement = Displacement<3, Double>(dx: 1, dy: 2, dz: 3)
        static let other = Displacement<3, Double>(dx: 4, dy: -5, dz: 6)

        @Test
        func `Displacement sum by hand`() {
            Self.record("Displacement.+(_:_:)", expected: 0) {
                Benchmark.consume(Self.displacement + Self.other)
            }
        }

        @Test
        func `Displacement difference by hand`() {
            Self.record("Displacement.-(_:_:)", expected: 0) {
                Benchmark.consume(Self.displacement - Self.other)
            }
        }

        @Test
        func `Displacement init by hand`() {
            Self.record("Displacement.init(_:)", expected: 0) {
                Benchmark.consume(Displacement<3, Double>([1, 2, 3]))
            }
        }

        @Test
        func `Displacement init components by hand`() {
            Self.record("Displacement.init(components:)", expected: 0) {
                Benchmark.consume(Displacement<3, Double>(components: Vector<3, Double>(x: 1, y: 2, z: 3)))
            }
        }

        @Test
        func `Displacement init repeating by hand`() {
            Self.record("Displacement.init(repeating:)", expected: 0) {
                Benchmark.consume(Displacement<3, Double>(repeating: 2))
            }
        }

        @Test
        func `Displacement subscript by hand`() {
            Self.record("Displacement.subscript(_:)", expected: 0) {
                Benchmark.consume(Self.displacement[2 as Ordinal])
            }
        }

        @Test
        func `Displacement zero by hand`() {
            Self.record("Displacement.zero", expected: 0) { Benchmark.consume(Displacement<3, Double>.zero) }
        }
    }
#endif
