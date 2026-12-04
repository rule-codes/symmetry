#if Pair
    import Pair
    import Symmetry
    import Symmetry_Pair
    import Testing

    extension Symmetry.Phase {
        @Suite struct Pairing {}
    }

    extension Symmetry.Phase.Pairing {

        @Test
        func `Phase Value pairs a phase with its payload`() {
            let value: Symmetry.Phase.Value<String> = Pair(.quarter, "east")

            #expect(value.first == .quarter)
            #expect(value.second == "east")
        }

        @Test
        func `Phase Value retains Pair transformations`() {
            let value: Symmetry.Phase.Value<Int> = Pair(.half, 2)
            let mapped = value.map(second: { $0 * 45 })

            #expect(mapped.first == .half)
            #expect(mapped.second == 90)
        }
    }
#endif
