import Foundation
import Testing

@testable import Symmetry

extension `Symmetry Tests`.Unit {

    @Test
    func `A rotation from cosine and sine turns counterclockwise for a positive sine`() {
        let rotation = Symmetry.Rotation<2, Double>(cos: 0.6, sin: 0.8)

        #expect(rotation.matrix[0][0] == 0.6)
        #expect(rotation.matrix[0][1] == -0.8)
        #expect(rotation.matrix[1][0] == 0.8)
        #expect(rotation.matrix[1][1] == 0.6)
    }

    @Test
    func `The identity rotation has ones on the diagonal`() {
        let rotation = Symmetry.Rotation<3, Double>.identity

        for row in 0..<3 {
            for column in 0..<3 {
                #expect(rotation.matrix[row][column] == (row == column ? 1 : 0))
            }
        }
    }

    @Test
    func `A two dimensional rotation encodes as keys a, b, c, d`() throws {
        let rotation = Symmetry.Rotation<2, Double>(cos: 0.6, sin: 0.8)

        let rotated = try JSONSerialization.jsonObject(with: JSONEncoder().encode(rotation)) as? [String: Double]

        #expect(rotated == ["a": 0.6, "b": -0.8, "c": 0.8, "d": 0.6])
    }

    @Test
    func `A phase encodes as its number of quarter turns, not as degrees`() throws {
        let encoded = try JSONEncoder().encode(Symmetry.Phase.allCases)

        #expect(String(decoding: encoded, as: UTF8.self) == "[0,1,2,3]")
    }
}

extension `Symmetry Tests`.Unit {

    @Test
    func `Two dimensional rotations are one value when all four entries agree`() throws {
        let rotation = Symmetry.Rotation<2, Double>(cos: 0.6, sin: 0.8)
        let mirrored = Symmetry.Rotation<2, Double>(cos: 0.6, sin: -0.8)
        let decoded = try JSONDecoder().decode(
            Symmetry.Rotation<2, Double>.self,
            from: JSONEncoder().encode(rotation)
        )

        #expect(decoded == rotation)
        #expect(rotation != mirrored)
        #expect(Set([rotation, decoded, mirrored]).count == 2)
    }
}

extension `Symmetry Tests`.Unit {

    @Test
    func `A phase gives the rotation by its degrees, counterclockwise`() {
        let matrices = Symmetry.Phase.allCases.map { phase in
            let matrix = Symmetry.Rotation<2, Int>(phase).matrix
            return [matrix[0][0], matrix[0][1], matrix[1][0], matrix[1][1]]
        }

        #expect(matrices == [[1, 0, 0, 1], [0, -1, 1, 0], [-1, 0, 0, -1], [0, 1, -1, 0]])
    }
}

extension `Symmetry Tests`.Unit {

    @Test
    func `Three dimensional rotations are one value only when every entry agrees`() {
        let identity = Symmetry.Rotation<3, Int>.identity
        var changed = identity
        changed.matrix[2][2] = -1

        #expect(identity == .identity)
        #expect(identity != changed)
        #expect(Set([identity, .identity, changed]).count == 2)
    }
}
