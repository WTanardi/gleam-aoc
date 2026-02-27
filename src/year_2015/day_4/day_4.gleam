import gleam/bit_array
import gleam/crypto
import gleam/int
import gleam/io
import gleam/string
import simplifile

pub fn part_1() {
  let assert Ok(input) = simplifile.read("src/year_2015/day_4/input.txt")

  input
  |> string.trim()
  |> calc_part_1(1)
  |> int.to_string()
  |> io.println()
}

fn calc_part_1(input: String, counter: Int) -> Int {
  let attempt = input <> int.to_string(counter)

  let hash = crypto.hash(crypto.Md5, bit_array.from_string(attempt))

  case hash {
    <<0:size(24), _:bits>> -> counter
    _ -> calc_part_1(input, counter + 1)
  }
}
