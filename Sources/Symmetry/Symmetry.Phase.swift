extension Symmetry {
    public enum Phase: Int, Sendable, Hashable, CaseIterable {

        case zero = 0

        case quarter = 1

        case half = 2

        case threeQuarter = 3
    }
}

extension Symmetry.Phase {

    @inlinable
    public var degrees: Int {
        rawValue * 90
    }

    /// The phase `degrees` names, reduced modulo 360, or nil unless it is a
    /// whole number of quarter turns. Any integer type is accepted, of either
    /// sign: -90 gives `threeQuarter`.
    @inlinable
    public init?<Degrees: BinaryInteger>(degrees: Degrees) {
        guard degrees.isMultiple(of: 90) else { return nil }
        var quarters = (degrees / 90) % 4
        if quarters < 0 { quarters += 4 }
        self.init(rawValue: Int(quarters))
    }
}

#if !hasFeature(Embedded)
    extension Symmetry.Phase: Codable {}
#endif

@available(*, deprecated, renamed: "Symmetry.Phase")
public typealias Phase = Symmetry.Phase
