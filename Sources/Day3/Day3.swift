struct Point: Comparable, Hashable {
  let x, y: Int

  static func < (lhs: Self, rhs: Self) -> Bool {
    lhs.x == rhs.x
    ? lhs.y < rhs.y
    : lhs.x < rhs.x
  }
}

struct Square: Hashable {
  let t1, t2, t3, t4: Point

  init(t1: Point, t2: Point, t3: Point, t4: Point) {
    let trees = [t1, t2, t3, t4].sorted()
    self.t1 = trees[0]
    self.t2 = trees[1]
    self.t3 = trees[2]
    self.t4 = trees[3]
  }
}

public func numberOfSquares(_ input: String, rotationEnabled: Bool) -> Int {
  let lines = input.split(separator: "\n")

  var trees: Set<Point> = []

  for (y, line) in lines.enumerated() {
    for (x, c) in line.enumerated() {
      if c == "#" {
        trees.insert(Point(x: x, y: y))
      }
    }
  }

  return squares(in: trees, rotationEnabled: rotationEnabled).count
}

private func squares(in trees: some Sequence<Point>, rotationEnabled: Bool) -> Set<Square> {
  var squares: Set<Square> = []
  for tree in trees {
    squares.formUnion(
      rotationEnabled
      ? findSquaresRotated(of: tree, in: trees)
      : findSquares(of: tree, in: trees)
    )
  }
  return squares
}

private func findSquares(of tree: Point, in trees: some Sequence<Point>) -> Set<Square> {
  var squares: Set<Square> = []

  for tree2 in trees {
    guard tree2 != tree else { continue }

    if tree2.x == tree.x {
      let distance = tree2.y - tree.y

      let tree3 = Point(x: tree.x + distance, y: tree.y)
      guard trees.contains(tree3) else { continue }

      let tree4 = Point(x: tree.x + distance, y: tree.y + distance)
      guard trees.contains(tree4) else { continue }

      squares.insert(Square(t1: tree, t2: tree2, t3: tree3, t4: tree4))
    }

  }

  return squares
}

private func findSquaresRotated(of tree: Point, in trees: some Sequence<Point>) -> Set<Square> {
  var squares: Set<Square> = []

  for tree2 in trees {
    guard tree2 != tree else { continue }

    let distanceY = tree2.y - tree.y
    let distanceX = tree2.x - tree.x

    let tree3 = Point(x: tree2.x - distanceY, y: tree2.y + distanceX)
    guard trees.contains(tree3) else { continue }

    let tree4 = Point(x: tree.x - distanceY, y: tree.y + distanceX)
    guard trees.contains(tree4) else { continue }

    squares.insert(Square(t1: tree, t2: tree2, t3: tree3, t4: tree4))

  }

  return squares
}
