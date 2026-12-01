import Day1
import Testing

struct Day1Tests {
  let testInput = """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

	@Test func part1Example() {
    #expect(productOfMostCommonIds(testInput) == 186276)
	}

	@Test func part1() {
		print("Part 1:", productOfMostCommonIds(input))
	}

	@Test func part2Example() {
    #expect(productOfLeastCommonIds(testInput) == 193050)
	}

	@Test func part2() {
    print("Part 2:", productOfLeastCommonIds(input))
	}
}
