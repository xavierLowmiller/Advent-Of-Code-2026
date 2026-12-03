import Day3
import Testing

struct Day3Tests {

  @Test(arguments: [
    ("""
      #...#
      .....
      .....
      .....
      #...#
      """, 1),
    ("""
      .#..#
      .....
      .....
      .#..#
      .....
      """, 1),
    ("""
      .....
      .....
      .##..
      .##..
      .....
      """, 1),
    ("""
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
      """, 1),
    ("""
      #..#
      .##.
      .##.
      #..#
      """, 2),
    ("""
      #...#
      .....
      ..#.#
      .....
      #.#.#
      """, 2),
    ("""
      #...#..
      .......
      ..#...#
      .......
      #...#..
      .......
      ..#...#
      """, 2),
    ("""
      .##..
      .##.#
      .....
      #.##.
      ..##.
      """, 2),
    ("""
      #.#.#
      .....
      #.#.#
      .....
      #.#.#
      """, 5),
    ("""
      #####
      #####
      #####
      #####
      #####
      """, 30),
  ])
  func part1Example(input: String, expected: Int) {
    #expect(numberOfSquares(input, rotationEnabled: false) == expected)
  }

  @Test func part1() {
    print("Part 1:", numberOfSquares(input, rotationEnabled: false))
  }

  @Test(arguments: [
    ("""
      #...#
      .....
      .....
      .....
      #...#
      """, 1),
    ("""
      .#...
      ....#
      .....
      #....
      ...#.
      """, 1),
    ("""
      ..#..
      .....
      #...#
      .....
      ..#..
      """, 1),
    ("""
      ....#..
      .......
      #......
      .......
      ......#
      .......
      ..#....
      """, 1),
    ("""
      #..#..#
      .......
      .......
      #..#..#
      .......
      .......
      #..#..#
      """, 6),
    ("""
      ..#....
      ....#..
      .#....#
      ...#...
      #....#.
      ..#....
      ....#..
      """, 6),
    ("""
      #.###
      .##.#
      ##.##
      .#.#.
      .##.#
      """, 5),
    ("""
      #######
      #######
      #######
      #######
      #######
      #######
      #######
      """, 196),
  ])
  func part2Example(input: String, expected: Int) {
    #expect(numberOfSquares(input, rotationEnabled: true) == expected)
  }

  @Test func part2() {
    print("Part 2:", numberOfSquares(input, rotationEnabled: true))
  }
}
