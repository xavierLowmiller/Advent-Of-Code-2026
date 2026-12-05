import Day4
import Testing

struct Day4Tests {
  @Test func part1Example() {
    let input = """
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???
    """

    let total = numberOfInstructionsPerLine(input)
    #expect(total == 16)
  }

  @Test func part1() {
    let total = numberOfInstructionsPerLine(input)
    print("Part 1:", total)
  }

  @Test func part2Example() {
    let input = """
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r
    """

    let total = numberOfInstructionsForEntireCode(input)
    #expect(total == 16)
  }

  @Test func part2() {
    print("Part 2:", numberOfInstructionsForEntireCode(input))
  }
}
