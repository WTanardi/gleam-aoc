import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

fn calc(x) {
  list.fold(x, 0, fn(acc, char) {
    case char {
      "(" -> acc + 1
      ")" -> acc - 1
      _ -> acc
    }
  })
}

fn calc_pt2(x) {
  // loop through the string array
  // increment index by one for every string passed
  // calculate the current floor
  // if current floor is equal to -1, stop, return the index
  // if not equal to -1,
  // continue looping through the string array

  list.fold_until(x, #(0, 0), fn(acc, char) {
    let #(floor, index) = acc

    let next_floor = case char {
      "(" -> floor + 1
      ")" -> floor - 1
      _ -> floor
    }

    let next_index = index + 1

    case next_floor {
      -1 -> list.Stop(#(next_floor, next_index))
      _ -> list.Continue(#(next_floor, next_index))
    }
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

pub fn part_1() {
  let assert Ok(input) = simplifile.read("src/year_2015/day_1/input.txt")

  input
  |> string.to_graphemes()
  |> calc()
  |> int.to_string()
  |> io.print()
}

pub fn part_2() {
  let assert Ok(input) = simplifile.read("src/year_2015/day_1/input.txt")

  input
  |> string.to_graphemes()
  |> calc_pt2_manual(floor: 0, index: 0)
  |> int.to_string()
  |> io.print()
}
