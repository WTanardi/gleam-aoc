import gleam/list
import gleam/string
import gleeunit/should

/// Part 1
// store a list of coordinates santa's been to
// loop through the input
// on santa's every movement, update the list of visited coords

pub fn part_1_test() {
  [
    #(">", 2),
    #("^>v<", 4),
    #("^v^v^v^v^v", 2),
  ]
  |> list.each(fn(a) {
    let #(input, expected) = a

    calc_part_1(input: input, visited_list: [#(0, 0)], current_coords: #(0, 0))
    |> list.unique()
    |> list.length()
    |> should.equal(expected)
  })
}

fn calc_part_1(
  input input: String,
  visited_list visited_list: List(#(Int, Int)),
  current_coords current_coords: #(Int, Int),
) {
  let input_list =
    input
    |> string.to_graphemes()

  let new_input = string.drop_start(input, 1)

  case input_list {
    [] -> visited_list
    [first, ..] -> {
      let #(x, y) = current_coords

      let new_coords = case first {
        "<" -> #(x - 1, y)
        ">" -> #(x + 1, y)
        "^" -> #(x, y + 1)
        "v" -> #(x, y - 1)
        _ -> #(x, y)
      }

      let new_visited_list = list.append(visited_list, [new_coords])

      calc_part_1(
        input: new_input,
        visited_list: new_visited_list,
        current_coords: new_coords,
      )
    }
  }
}
