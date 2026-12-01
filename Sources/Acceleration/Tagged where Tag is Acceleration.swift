public import Quantity

extension Tagged::Tagged where Tag == Acceleration, Underlying: Numeric {
    /// The velocity gained at this acceleration in `rhs`.
    @inlinable
    public static func * (lhs: Self, rhs: Time.Duration.Value<Underlying>) -> Velocity.Value<Underlying> {
        Velocity.amount(lhs.underlying * rhs.underlying)
    }
}
