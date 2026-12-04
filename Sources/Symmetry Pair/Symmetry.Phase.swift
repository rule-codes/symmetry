#if Pair
    public import Pair
    public import Symmetry

    extension Symmetry.Phase {

        public typealias Value<Payload> = Pair<Symmetry.Phase, Payload>
    }
#endif
