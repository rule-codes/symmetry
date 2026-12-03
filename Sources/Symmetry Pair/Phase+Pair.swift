#if Pair
    public import Pair
    public import Symmetry

    extension Phase {

        public typealias Value<Payload> = Pair<Phase, Payload>
    }
#endif
