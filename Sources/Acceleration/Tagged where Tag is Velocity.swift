public import Quantity

extension Tagged::Tagged where Tag == Velocity, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Time.Duration.Value<Underlying>) -> Acceleration.Value<Underlying> {
        Acceleration.amount(lhs.underlying / rhs.underlying)
    }
}
