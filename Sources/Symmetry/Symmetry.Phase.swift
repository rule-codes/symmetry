extension Symmetry {
    @frozen public enum Phase: Int, Hashable, CaseIterable {

        case zero = 0

        case quarter = 1

        case half = 2

        case threeQuarter = 3
    }
}

extension Symmetry.Phase {

    @inlinable
    public var degrees: Int {
        switch self {
        case .zero: 0
        case .quarter: 90
        case .half: 180
        case .threeQuarter: 270
        }
    }

    @inlinable
    public init?<Degrees: BinaryInteger>(degrees: Degrees) {
        let turned = Int(exactly: degrees) ?? Int(truncatingIfNeeded: degrees % 360)
        guard turned.isMultiple(of: 90) else { return nil }
        self.init(rawValue: (turned / 90) & 3)
    }
}

#if !hasFeature(Embedded)
    extension Symmetry.Phase: Codable {}
#endif
