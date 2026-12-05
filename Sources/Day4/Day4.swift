public func numberOfInstructionsPerLine(_ input: String) -> Int {
  input.split(separator: "\n")
    .map { shortestCycle(matching: $0) }
    .reduce(0, +)
}

public func numberOfInstructionsForEntireCode(_ input: String) -> Int {
  shortestCycle(matching: input.filter{ !$0.isWhitespace })
}

private func shortestCycle(matching barcode: some StringProtocol) -> Int {
  let barcode = Array(barcode)

  // Try different lengths at which the sequence can be folded
outer:
  for length in 1...barcode.count {
    var charactersSeen: [Int: Character] = [:]

    // Iterate over all characters in a modulo fashion to 'fold' the sequence
    for (index, c) in barcode.enumerated() where c != "?" {

      let index = index % length

      if let existing = charactersSeen[index] {
        // Character doesn't match previous modulo index, try next loop length
        guard existing == c else { continue outer }
      } else {
        charactersSeen[index] = c
      }
    }

    // All characters match their previous modulo index, can loop at this length
    return length
  }

  return -1
}
