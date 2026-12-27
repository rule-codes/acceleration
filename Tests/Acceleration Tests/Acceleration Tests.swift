import Acceleration
import Testing

enum `Acceleration Tests` {}

extension `Acceleration Tests` {
    @Suite struct `Acceleration is a kind of quantity in metres per second squared` {
        @Test func `Its dimension is length: 1, time: -2`() {
            #expect(Acceleration.dimension == Quantity.Dimension(length: 1, time: -2))
        }

        @Test func `An amount given in metres per second squared keeps its scalar`() {
            #expect(Acceleration.amount(2.5).underlying == 2.5)
        }
    }

    @Suite struct `An acceleration is a velocity over a time` {
        @Test func `Its dimension balances`() throws {
            #expect(try Acceleration.dimension == Velocity.dimension / Time.Duration.dimension)
        }

        @Test func `A velocity over a time, and back`() {
            let gain = Velocity.amount(6.0) / Time.Duration.seconds(2.0)
            #expect(gain == Acceleration.amount(3.0))
            #expect(gain * Time.Duration.seconds(2.0) == Velocity.amount(6.0))
        }
    }
}
