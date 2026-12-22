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
    func `The identity rotation has ones on the diagonal and the identity shear has every factor zero`() {
        let rotation = Symmetry.Rotation<3, Double>.identity
        let shear = Symmetry.Shear<3, Double>.identity

        for row in 0..<3 {
            for column in 0..<3 {
                #expect(rotation.matrix[row][column] == (row == column ? 1 : 0))
                #expect(shear.factors[row][column] == 0)
            }
        }
    }

    @Test
    func `A two dimensional rotation encodes as keys a, b, c, d and a shear as keys x and y`() throws {
        let rotation = Symmetry.Rotation<2, Double>(cos: 0.6, sin: 0.8)
        let shear = Symmetry.Shear<2, Double>(x: 2, y: -4)

        let rotated = try JSONSerialization.jsonObject(with: JSONEncoder().encode(rotation)) as? [String: Double]
        let sheared = try JSONSerialization.jsonObject(with: JSONEncoder().encode(shear)) as? [String: Double]

        #expect(rotated == ["a": 0.6, "b": -0.8, "c": 0.8, "d": 0.6])
        #expect(sheared == ["x": 2, "y": -4])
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

    @Test
    func `Setting a shear factor changes that factor and leaves the diagonal zero`() {
        var shear = Symmetry.Shear<2, Double>(x: 2, y: 3)
        shear.x = 5
        shear.y = 7

        #expect(shear.factors[0][1] == 5)
        #expect(shear.factors[1][0] == 7)
        #expect(shear.factors[0][0] == 0)
        #expect(shear.factors[1][1] == 0)
        #expect(Set([shear, Symmetry.Shear<2, Double>(x: 5, y: 7)]).count == 1)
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
