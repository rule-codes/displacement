import Vector

extension Displacement where N == 1 {
    public init(dx: Scalar) {
        self.init(components: Vector(x: dx))
    }

    public var dx: Scalar { components.x }
}
