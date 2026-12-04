#if Tagged
    public import Tagged

    extension Tagged where Tag: ~Copyable & ~Escapable {
        @available(*, deprecated, message: "rewrite: Tagged.init(Displacement(dx: $0))")
        public init<Scalar>(dx: Scalar)
        where Underlying == Displacement<1, Scalar> {
            self.init(Displacement(dx: dx))
        }

        @available(*, deprecated, message: "rewrite: Tagged.init(Displacement(dx: $0, dy: $1))")
        public init<Scalar>(dx: Scalar, dy: Scalar)
        where Underlying == Displacement<2, Scalar> {
            self.init(Displacement(dx: dx, dy: dy))
        }

        @available(*, deprecated, message: "rewrite: Tagged.init(Displacement(dx: $0, dy: $1, dz: $2))")
        public init<Scalar>(dx: Scalar, dy: Scalar, dz: Scalar)
        where Underlying == Displacement<3, Scalar> {
            self.init(Displacement(dx: dx, dy: dy, dz: dz))
        }
    }
#endif
