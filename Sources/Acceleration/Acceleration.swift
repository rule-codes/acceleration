/// Acceleration: how fast a velocity changes, stored in metres per second squared.
public enum Acceleration {}

extension Acceleration: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 1, time: -2) }
}

extension Acceleration {
    /// An amount of acceleration, its scalar in metres per second squared.
    public typealias Value<Scalar> = Tagged<Acceleration, Scalar>
}
