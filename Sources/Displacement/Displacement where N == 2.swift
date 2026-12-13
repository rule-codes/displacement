import Vector

extension Displacement where N == 2 {
    public init(dx: Scalar, dy: Scalar) {
        self.init(components: Vector(x: dx, y: dy))
    }

    public var dx: Scalar { components.x }

    public var dy: Scalar { components.y }
}
