#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Symmetry
    import Testing

    extension Allocations {
        static let symmetryMatrix: InlineArray<2, InlineArray<2, Double>> = [[0, 0.5], [0.25, 0]]
        static let symmetryRotation: Symmetry.Rotation<2, Double> = .init(cos: 0, sin: 1)
        static let symmetryShear: Symmetry.Shear<2, Double> = .init(x: 0.5, y: 0.25)
        static let symmetryDegrees: Int = 270
        static let symmetryRotationJSON = Data(#"{"a":0,"b":-1,"c":1,"d":0}"#.utf8)
        static let symmetryShearJSON = Data(#"{"x":0.5,"y":0.25}"#.utf8)

        @Test
        func `Symmetry.Phase.init(degrees:)`() {
            Self.record("Symmetry.Phase.init(degrees:)", expected: 0) {
                Benchmark.consume(Symmetry.Phase(degrees: Self.symmetryDegrees))
            }
        }

        @Test
        func `Symmetry.Rotation.init(matrix:)`() {
            Self.record("Symmetry.Rotation.init(matrix:)", expected: 0) {
                Benchmark.consume(Symmetry.Rotation<2, Double>(matrix: Self.symmetryMatrix))
            }
        }

        @Test
        func `Symmetry.Rotation.identity`() {
            Self.record("Symmetry.Rotation.identity", expected: 0) {
                Benchmark.consume(Symmetry.Rotation<2, Double>.identity)
            }
        }

        @Test
        func `Symmetry.Shear.init(_:)`() {
            Self.record("Symmetry.Shear.init(_:)", expected: 0) {
                Benchmark.consume(Symmetry.Shear<2, Double>(Self.symmetryMatrix))
            }
        }

        @Test
        func `Symmetry.Shear.factors`() {
            Self.record("Symmetry.Shear.factors", expected: 0) {
                Benchmark.consume(Self.symmetryShear.factors)
            }
        }

        @Test
        func `Symmetry.Shear.identity`() {
            Self.record("Symmetry.Shear.identity", expected: 0) {
                Benchmark.consume(Symmetry.Shear<2, Double>.identity)
            }
        }

        @Test
        func `Symmetry.Rotation.encode(to:)`() {
            let encoder = JSONEncoder()
            Self.record("Symmetry.Rotation.encode(to:)", expected: 16) {
                do { Benchmark.consume(try encoder.encode(Self.symmetryRotation)) } catch {}
            }
        }

        @Test
        func `Symmetry.Rotation.init(from:)`() {
            let decoder = JSONDecoder()
            Self.record("Symmetry.Rotation.init(from:)", expected: 24) {
                do { Benchmark.consume(try decoder.decode(Symmetry.Rotation<2, Double>.self, from: Self.symmetryRotationJSON)) } catch {}
            }
        }

        @Test
        func `Symmetry.Shear.encode(to:)`() {
            let encoder = JSONEncoder()
            Self.record("Symmetry.Shear.encode(to:)", expected: 16) {
                do { Benchmark.consume(try encoder.encode(Self.symmetryShear)) } catch {}
            }
        }

        @Test
        func `Symmetry.Shear.init(from:)`() {
            let decoder = JSONDecoder()
            Self.record("Symmetry.Shear.init(from:)", expected: 24) {
                do { Benchmark.consume(try decoder.decode(Symmetry.Shear<2, Double>.self, from: Self.symmetryShearJSON)) } catch {}
            }
        }
    }
#endif
