public import Quantity

extension Tagged::Tagged where Tag == Acceleration, Underlying: Numeric {
    @inlinable
    public static func * (lhs: Self, rhs: Time.Duration.Value<Underlying>) -> Velocity.Value<Underlying> {
        Velocity.amount(lhs.underlying * rhs.underlying)
    }
}
