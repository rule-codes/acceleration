public import Quantity

extension Tagged::Tagged where Tag == Velocity, Underlying: FloatingPoint {
    /// How fast this velocity is gained in `rhs`: an acceleration.
    @inlinable
    public static func / (lhs: Self, rhs: Time.Duration.Value<Underlying>) -> Acceleration.Value<Underlying> {
        Acceleration.amount(lhs.underlying / rhs.underlying)
    }
}
