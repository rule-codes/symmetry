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

    @Test(arguments: [-720, -450, -360, -90, 0, 90, 180, 270, 360, 450, 810])
    func `A phase in degrees always lies from 0 to 270`(degrees: Int) throws {
        let phase = try #require(Symmetry.Phase(degrees: degrees))
        #expect((0...270).contains(phase.degrees))
        #expect(phase.degrees % 90 == 0)
    }
}
