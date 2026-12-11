public enum Acceleration {}

extension Acceleration: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 1, time: -2) }
}

extension Acceleration {
    public typealias Value<Scalar> = Tagged<Acceleration, Scalar>
}
