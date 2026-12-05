public func sumOfAllReachableNumbers(_ input: String) -> Int {
  let buttons = input.split(whereSeparator: \.isWhitespace).map { try! Button($0) }

  var explored: Set<Int> = []
  var toCheck = [0]

  while !toCheck.isEmpty {
    let current = toCheck.removeLast()
    explored.insert(current)

    for button in buttons {
      var state = current
      button.press(&state)
      guard !explored.contains(state), state <= 9999 else { continue }
      toCheck.append(state)
    }
  }

  return explored.reduce(0, +)
}

public func sumOfNumbersReachableIn3Presses(_ input: String) -> Int {
  let buttons = input.split(whereSeparator: \.isWhitespace).map { try! Button($0) }

  var results: Set<Int> = [0]

  for b1 in buttons {
    for b2 in buttons {
      for b3 in buttons {

        var state = 0
        b1.press(&state)
        b2.press(&state)
        b3.press(&state)
        results.insert(state)
      }

      var state = 0
      b1.press(&state)
      b2.press(&state)
      results.insert(state)
    }

    var state = 0
    b1.press(&state)
    results.insert(state)
  }

  return results.reduce(0, +)
}

enum Button: Hashable {
  case literal(Int)
  case mult(Int)
  case div(Int)
  case replace(Int, Int)
  case oct
  case back

  func press(_ state: inout Int) {
    switch self {
    case .literal(let digit):
      state *= 10
      state += digit
    case .mult(let factor):
      state *= factor
    case .div(let divisor):
      state /= divisor
    case .replace(let a, let b):
      state = Int(String(state).replacing("\(a)", with: "\(b)"))!
    case .oct:
      state = Int(String(state, radix: 8))!
    case .back:
      state /= 10
    }
  }

  init(_ input: Substring) throws {

    if let match = try /\[(\d)\]/.firstMatch(in: input) {
      self = .literal(Int(match.output.1)!)
    } else if let match = try /\[\*(\d)\]/.firstMatch(in: input) {
      self = .mult(Int(match.output.1)!)
    } else if let match = try /\[\/(\d)\]/.firstMatch(in: input) {
      self = .div(Int(match.output.1)!)
    } else if let match = try /\[(\d)->(\d)\]/.firstMatch(in: input) {
      self = .replace(Int(match.output.1)!, Int(match.output.2)!)
    } else if let _ = try /\[oct\]/.firstMatch(in: input) {
      self = .oct
    } else if let _ = try /\[bksp\]/.firstMatch(in: input) {
      self = .back
    } else {
      struct ParsingError: Error {}
      throw ParsingError()
    }
  }
}
