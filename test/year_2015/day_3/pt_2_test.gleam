import gleam/list
import gleam/string
import gleeunit/should

/// Part 2
// store a list of coordinates santa's been to
// loop through the input
// on santa's every movement, update the list of visited coords

pub fn part_2_test() {
  [
    #("^v", 3),
    #("^>v<", 3),
    #("^v^v^v^v^v", 11),
  ]
  |> list.each(fn(a) {
    let #(input, expected) = a

    calc_part_2(
      input: input,
      visited_list: [#(0, 0)],
      current_santa_coords: #(0, 0),
      current_robo_coords: #(0, 0),
    )
    |> list.unique()
    |> list.length()
    |> should.equal(expected)
  })
}

fn calc_part_2(
  input input: String,
  visited_list visited_list: List(#(Int, Int)),
  current_santa_coords current_santa_coords: #(Int, Int),
  current_robo_coords current_robo_coords: #(Int, Int),
) {
  let input_list =
    input
    |> string.to_graphemes()

  let new_input = string.drop_start(input, 2)

  case input_list {
    [] -> visited_list
    [first, second, ..] -> {
      let #(x, y) = current_santa_coords

      let new_santa_coords = case first {
        "<" -> #(x - 1, y)
        ">" -> #(x + 1, y)
        "^" -> #(x, y + 1)
        "v" -> #(x, y - 1)
        _ -> #(x, y)
      }

      let #(a, b) = current_robo_coords

      let new_robo_coords = case second {
        "<" -> #(a - 1, b)
        ">" -> #(a + 1, b)
        "^" -> #(a, b + 1)
        "v" -> #(a, b - 1)
        _ -> #(a, b)
      }

      let new_visited_list =
        list.append(visited_list, [new_santa_coords, new_robo_coords])

      calc_part_2(
        input: new_input,
        visited_list: new_visited_list,
        current_santa_coords: new_santa_coords,
        current_robo_coords: new_robo_coords,
      )
    }
    [last] -> {
      let #(x, y) = current_santa_coords

      let new_santa_coords = case last {
        "<" -> #(x - 1, y)
        ">" -> #(x + 1, y)
        "^" -> #(x, y + 1)
        "v" -> #(x, y - 1)
        _ -> #(x, y)
      }

      let new_visited_list = list.append(visited_list, [new_santa_coords])

      calc_part_2(
        input: new_input,
        visited_list: new_visited_list,
        current_santa_coords: new_santa_coords,
        current_robo_coords: current_robo_coords,
      )
    }
  }
}
