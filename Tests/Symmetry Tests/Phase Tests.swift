import Testing

@testable import Symmetry

extension `Symmetry Tests`.Unit {

    @Test
    func `Phase from degrees reduces modulo 360`() {
        #expect(Symmetry.Phase(degrees: 0) == .zero)
        #expect(Symmetry.Phase(degrees: 90) == .quarter)
        #expect(Symmetry.Phase(degrees: 540) == .half)
        #expect(Symmetry.Phase(degrees: -90) == .threeQuarter)
        #expect(Symmetry.Phase(degrees: -720) == .zero)
        #expect(Symmetry.Phase(degrees: 45) == nil)
    }

    @Test
    func `Phase from degrees accepts any integer type`() {
        #expect(Symmetry.Phase(degrees: UInt16(270)) == .threeQuarter)
        #expect(Symmetry.Phase(degrees: Int8(-90)) == .threeQuarter)
        #expect(Symmetry.Phase(degrees: Int64.max - Int64.max % 90) != nil)
        #expect(Symmetry.Phase.threeQuarter.degrees == 270)
    }

    @Test(arguments: [Int.min, Int.min + 1, Int.min + 8, -91, -60, -1, 1, 89, 91, 1080, Int.max - 7, Int.max - 1, Int.max])
    func `A phase differs from its degrees by whole turns, and only whole quarters have one`(degrees: Int) {
        let phase = Symmetry.Phase(degrees: degrees)
        #expect((phase == nil) == (degrees % 90 != 0))
        if let phase {
            #expect((Int128(degrees) - Int128(phase.degrees)).isMultiple(of: 360))
        }
    }

    @Test
    func `Phase from degrees reads numbers that do not fit in Int`() {
        let turns = (Int128(Int.max) + 1) * 360
        #expect(Symmetry.Phase(degrees: turns) == .zero)
        #expect(Symmetry.Phase(degrees: turns + 180) == .half)
        #expect(Symmetry.Phase(degrees: -turns - 90) == .threeQuarter)
        #expect(Symmetry.Phase(degrees: turns + 1) == nil)
        #expect(Symmetry.Phase(degrees: UInt64.max - UInt64.max % 360 - 270) == .quarter)
    }

    @Test
    func `Each phase is a whole number of right angles`() {
        #expect(Symmetry.Phase.allCases.map(\.degrees) == [0, 90, 180, 270])
    }

    @Test(arguments: [-720, -450, -360, -90, 0, 90, 180, 270, 360, 450, 810])
    func `A phase in degrees always lies from 0 to 270`(degrees: Int) throws {
        let phase = try #require(Symmetry.Phase(degrees: degrees))
        #expect((0...270).contains(phase.degrees))
        #expect(phase.degrees % 90 == 0)
    }
}
