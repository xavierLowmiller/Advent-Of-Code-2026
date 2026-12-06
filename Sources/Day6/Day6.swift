import AOCAlgorithms

private struct Point: Hashable, CustomStringConvertible {
  let id: Int
  let x, y: Int

  var description: String {
    "\(x),\(y)"
  }
}

public func centralLight(_ input: String) -> Int {
  let connections = parseConnections(input)

  let corners = Array(connections.filter({ $0.value.count == 2 }).keys)
  let c1 = corners[0]
  let c2 = corners[1]
  let c3 = corners[2]
  let c4 = corners[3]

  return connections.keys.first(where: {
    let d1 = shortestDistance(from: $0, to: c1, in: connections)
    let d2 = shortestDistance(from: $0, to: c2, in: connections)
    let d3 = shortestDistance(from: $0, to: c3, in: connections)
    let d4 = shortestDistance(from: $0, to: c4, in: connections)

    return d1 == d2 && d2 == d3 && d3 == d4
  })!
}

public func coordinates(of id: Int, in input: String, given: [Int: (Int, Int)]) -> String {
  let connections = parseConnections(input)

  // Figure out the corners
  let corners = findCorners(in: connections, given: given)

  // Add corners to known points
  var given = given
  for corner in corners {
    given[corner.id] = (corner.x, corner.y)
  }

  let points = eligiblePoints(of: id, in: connections, given: given)
  assert(points.count == 1)

  return points.first!.description
}

private func findCorners(in connections: [Int: Set<Int>], given: [Int: (Int, Int)]) -> [Point] {
  let corners = connections.filter({ $0.value.count == 2 }).keys
  let allCandidates: Set<Point> = corners.reduce(into: []) {
    $0.formUnion(eligiblePoints(of: $1, in: connections, given: given))
  }

  let extent = Int(Double(connections.count).squareRoot()) - 1

  let topLeft = allCandidates.first(where: { c in
    allCandidates.contains(where: { $0.x == c.x + extent && $0.y == c.y }) &&
    allCandidates.contains(where: { $0.x == c.x && $0.y == c.y + extent }) &&
    allCandidates.contains(where: { $0.x == c.x + extent && $0.y == c.y + extent })
  })!

  return allCandidates.filter {
    $0.x == topLeft.x && $0.y == topLeft.y ||
    $0.x == topLeft.x + extent && $0.y == topLeft.y ||
    $0.x == topLeft.x && $0.y == topLeft.y + extent ||
    $0.x == topLeft.x + extent && $0.y == topLeft.y + extent
  }
}

private func eligiblePoints(of id: Int, in connections: [Int: Set<Int>], given: [Int: (Int, Int)]) -> Set<Point> {
  if let given = given[id] {
    return [Point(id: id, x: given.0, y: given.1)]
  }

  // Figure out distance from `id` to `given`s
  let distances: [(d: Int, x: Int, y: Int)] = given.map { otherId, coords in
    let d = shortestDistance(from: id, to: otherId, in: connections)
    return (d, coords.0, coords.1)
  }

  // Choose coordinates for ID such that their Manhattan distance matches
  // (by brute force)

  let extent = Int(Double(connections.count).squareRoot())

  // Rough estimate of area
  let minX = distances.map(\.x).max()! - extent
  let maxX = distances.map(\.x).min()! + extent
  let minY = distances.map(\.y).min()! - extent
  let maxY = distances.map(\.y).max()! + extent

  var eligiblePoints: Set<Point> = []

  for x in (minX...maxX).shuffled() {
    for y in (minY...maxY).shuffled() {
      guard distances.allSatisfy({
        manhattanDistance((x, y), ($0.x, $0.y)) == $0.d
      }) else { continue }

      eligiblePoints.insert(Point(id: id, x: x, y: y))
    }
  }

  return eligiblePoints
}

private func parseConnections(_ input: String) -> [Int: Set<Int>] {
  var connections: [Int: Set<Int>] = [:]

  for line in input.split(separator: "\n") {
    // Format: a-b,c,d
    let a = Int(line.split(separator: "-")[0])!
    for b in line.split(separator: "-")[1].split(separator: ",").map({ Int($0)! }) {
      connections[a, default: []].insert(b)
      connections[b, default: []].insert(a)
    }
  }

  return connections
}

private func shortestDistance(from: Int, to: Int, in connections: [Int: Set<Int>]) -> Int {
  aStar(start: from, goal: to, neighbors: { connections[$0]! })!.count - 1
}

private func manhattanDistance(_ a: (x: Int, y: Int), _ b: (x: Int, y: Int)) -> Int {
  abs(a.x - b.x) + abs(a.y - b.y)
}
