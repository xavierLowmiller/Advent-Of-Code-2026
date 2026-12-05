import Day5
import Testing

struct Day5Tests {
  @Test func part1Example() {
    let input = """
    [9] [*9] [/2] [1->9] [oct] [bksp]
    """

    #expect(sumOfNumbersReachableIn3Presses(input) == 4268)
  }

  @Test func part1() {
    print("Part 1:", sumOfNumbersReachableIn3Presses(input))
  }

  @Test func part2Example() {
    let input = """
    [9] [*9] [/2] [1->9] [oct] [bksp]
    """

    #expect(sumOfAllReachableNumbers(input) == 35332647)
  }

  @Test func part2() {
    print("Part 2:", sumOfAllReachableNumbers(input))
  }
}
