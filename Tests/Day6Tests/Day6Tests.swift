import Day6
import Testing

struct Day6Tests {
  let testInput = """
  7-8
  6-9,8
  1-4,6
  5-7,6,2
  9-2,4
  3-1
  8-3
  """

  @Test func part1Example() {
    #expect(centralLight(testInput) == 6)
  }

  @Test func part1() {
    print("Part 1:", centralLight(input))
  }

  @Test func part2Example() {
    let coordinates = coordinates(of: 7, in: testInput, given: [
      1: (11, 20),
      2: (10, 22),
      3: (12, 20),
    ])
    #expect(coordinates == "12,22")
  }

  @Test func part2() {
    let coordinates = coordinates(of: 2026, in: input, given: [
      1: (47, 30),
      2: (29, 59),
      3: (56, 35),
    ])
    print("Part 2:", coordinates)
  }
}
