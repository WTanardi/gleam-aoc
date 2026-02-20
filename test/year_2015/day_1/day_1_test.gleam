import gleam/list
import gleam/string
import gleeunit/should

fn calc_part_1(input, acc) {
  input
  |> string.to_graphemes()
  |> list.fold(acc, fn(acc, char) {
    case char {
      "(" -> acc + 1
      ")" -> acc - 1
      _ -> acc
    }
  })
}

pub fn part_1_test() {
  let floor = 0

  [
    #("(())", 0),
    #("() ()", 0),
    #("(((", 3),
    #("(()(()(", 3),
    #("))(((((", 3),
    #("())", -1),
    #("))(", -1),
    #(")))", -3),
    #(")())())", -3),
  ]
  |> list.each(fn(a) {
    let #(input, expected) = a

    calc_part_1(input, floor)
    |> should.equal(expected)
  })
}

fn calc_pt2_manual(
  string_list string_list: List(String),
  floor floor: Int,
  index index: Int,
) -> Int {
  case string_list {
    [] -> index
    [first, ..rest] -> {
      let next_floor = case first {
        "(" -> floor + 1
        ")" -> floor - 1
        _ -> floor
      }

      let next_index = index + 1

      case next_floor {
        -1 -> next_index
        _ -> calc_pt2_manual(rest, next_floor, next_index)
      }
    }
  }
}

pub fn part_2_test() {
  [
    #(")", 1),
    #("()())", 5),
  ]
  |> list.each(fn(a) {
    let #(input, expected) = a

    let chars = string.to_graphemes(input)

    calc_pt2_manual(string_list: chars, floor: 0, index: 0)
    |> should.equal(expected)
  })
}
