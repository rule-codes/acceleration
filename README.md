# acceleration

Use this package when a value is acceleration: how fast a velocity changes. Start from `Acceleration`, a kind of quantity of swift-quantity, and make an amount with `Acceleration.amount(_:)`; it is a `Acceleration.Value<Scalar>`, a `Tagged<Acceleration, Scalar>`.

## Laws

- An amount of acceleration is stored in metres per second squared, the coherent SI unit, and is laid out exactly as its scalar.
- Its dimension is length: 1, time: -2 (exponents of the base dimensions).
- Amounts of acceleration add, scale and compare as swift-quantity gives every kind; they never mix with another kind, even one of the same dimension.
- A velocity over a time is an acceleration, and an acceleration for a time is a velocity.
