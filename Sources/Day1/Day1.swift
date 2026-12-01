public func productOfMostCommonIds(_ input: String) -> Int {
  let mostCommon = sortedIdsByFrequency(input).prefix(3)

  return mostCommon.reduce(1, *)
}

public func productOfLeastCommonIds(_ input: String) -> Int {
  let mostCommon = sortedIdsByFrequency(input).suffix(3)

  return mostCommon.reduce(1, *)
}

private func sortedIdsByFrequency(_ input: String) -> [Int] {
  let ids = input.split(separator: "\n").map { Int($0)! }

  var idsCount: [Int: Int] = [:]

  for id in ids {
    idsCount[id, default: 0] += 1
  }

  return idsCount.sorted(by: { $0.value > $1.value }).map(\.key)
}
