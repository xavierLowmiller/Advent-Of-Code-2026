import Day2
import Testing

struct Day2Tests {
  @Test(arguments: [
    ("obbvb", 16),
    ("roygbv", 11),
    ("vbgyor", 30),
    ("vvvvvv", 35),
  ])
  func part1Example(input: String, expected: Int) {
    #expect(followSteps(input) == expected)
  }

  @Test func part1() {
    print("Part 1:", followSteps(input))
  }

  @Test(arguments: [
    ("rybryb", 32),
    ("vrvbvg", 33),
    ("groovyyoyo", 55),
    ("roygbvroygbvroygbv", 103),
  ])
  func part2Example(input: String, expected: Int) {
    #expect(followStepsMax(input) == expected)
  }

  @Test func part2() {
    print("Part 2:", followStepsMax(input))
  }
}
