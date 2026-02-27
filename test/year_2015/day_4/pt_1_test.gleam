import gleam/bit_array
import gleam/crypto
import gleam/int
import gleam/list
import gleam/result
import gleeunit/should

pub fn part_1_test() {
  [
    #("abcdef", 609_043),
    #("pqrstuv", 1_048_970),
  ]
  |> list.each(fn(a) {
    let #(input, expected) = a

    optimized_find(input, 0)
    |> should.equal(expected)
  })
}

fn optimized_find(input: String, counter: Int) -> Int {
  // Convert to string only when needed for the hash
  let attempt = input <> int.to_string(counter)

  // Hash it
  let hash = crypto.hash(crypto.Md5, bit_array.from_string(attempt))

  // Check the first 20 bits (5 hex zeros)
  case hash {
    <<0:size(20), _:bits>> -> counter
    _ -> optimized_find(input, counter + 1)
    // Simple integer addition!
  }
}

fn find(input, number) {
  let new_input = {
    input <> number
  }

  let hashed_input =
    crypto.hash(crypto.Md5, bit_array.from_string(new_input))
    |> bit_array.to_string()
    |> result.unwrap("")

  case hashed_input {
    "00000" <> _ -> number
    _ -> {
      let new_number =
        number
        |> int.parse()
        |> result.unwrap(0)
        |> int.add(1)
        |> int.to_string()

      find(input, new_number)
    }
  }
}
