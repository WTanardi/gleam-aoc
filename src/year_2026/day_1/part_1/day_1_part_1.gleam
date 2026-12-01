import gleam/dict.{type Dict}
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/result
import gleam/string
import simplifile

// Pseudocode:
// 1. read input
// 2. store input as one array of string
// 3. loop through input_array
// 4. parse row string to integer
// 5. create dict to keep count of the frequency of each number
// 5. loop through input_array, incrementing dict value each time key is found
// 6. save the 3 numbers that have the highest frequency
// 7. multiply them
// 8. return

pub fn part_1() {
  let assert Ok(input) = simplifile.read("src/year_2026/day_1/part_1/input.txt")

  let inputs =
    input
    |> string.trim_end
    |> string.split(on: "\n")

  let freq_dict =
    inputs
    |> list.unique()
    |> list.fold(dict.new(), fn(acc, word) {
      dict.insert(into: acc, for: word, insert: 0)
    })

  let final_dict =
    list.fold(over: inputs, from: freq_dict, with: fn(acc, item) {
      case dict.has_key(acc, item) {
        True -> increment(acc, item)
        False -> acc
      }
    })

  final_dict
  |> dict.to_list()
  |> list.sort(fn(a, b) { int.compare(a.1, b.1) })
  |> list.reverse()
  |> list.take(up_to: 3)
  |> list.fold(from: 1, with: fn(acc, item) {
    let num =
      item.0
      |> int.parse()
      |> result.unwrap(1)

    acc * num
  })
  |> int.to_string()
  |> io.print()
}

pub fn increment(counts: Dict(k, Int), key: k) -> Dict(k, Int) {
  use existing <- dict.upsert(in: counts, update: key)
  case existing {
    Some(count) -> count + 1
    None -> 1
  }
}
