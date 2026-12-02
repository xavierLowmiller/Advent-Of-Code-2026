public func followSteps(_ input: String) -> Int {
  let seq = Array("roygbv")

  var index = 0
  var input = input[...]

  while !input.isEmpty {
    let target = input.removeFirst()

    index += 1
    while seq[index % seq.count] != target {
      index += 1
    }
  }

  return index
}

public func followStepsMax(_ input: String) -> Int {
  let seq = Array("roygbv")

  var index = 0
  var input = input[...]

  while !input.isEmpty {
    let target = input.nextBestElement(index: index)

    index += 1
    while seq[index % seq.count] != target {
      index += 1
    }
  }

  return index
}

private extension Substring {
  /// Removes the 'best' element for the current index
  mutating func nextBestElement(index: Int) -> Character {
    let seq = Array("roygbv")
    let current = seq[index % seq.count]

    if let index = firstIndex(of: current) {
      return remove(at: index)
    } else {
      return nextBestElement(index: index - 1)
    }
  }
}
