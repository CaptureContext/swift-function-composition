import Testing
@testable import _Tuples

@Suite
struct TuplesTests {
	@Test
	func pack() {
		let function: (Int, String) -> String = { "\($0):\($1)" }
		let packed: ((Int, String)) -> String = _Tuples.pack(function)

		#expect(packed((42, "answer")) == "42:answer")
	}

	@Test
	func unpack() {
		let function: ((Int, String)) -> String = { "\($0.0):\($0.1)" }
		let unpacked: (Int, String) -> String = _Tuples.unpack(function)

		#expect(unpacked(42, "answer") == "42:answer")
	}

	@Test
	func scope() {
		let scoped: (Int, Int, Int) -> (Int, Int, Int) = _Tuples.scope({ $0 * 2 })

		#expect(scoped(1, 2, 3) == (2, 4, 6))
	}

	@Test
	func asyncPack() async {
		let function: (Int, Int) async -> Int = { $0 + $1 }
		let packed: ((Int, Int)) async -> Int = _Tuples.pack(function)

		#expect(await packed((2, 3)) == 5)
	}

	@Test
	func throwingUnpack() throws {
		let function: ((Int, Int)) throws -> Int = { $0.0 + $0.1 }
		let unpacked: (Int, Int) throws -> Int = _Tuples.unpack(function)

		#expect(try unpacked(2, 3) == 5)
	}
}
