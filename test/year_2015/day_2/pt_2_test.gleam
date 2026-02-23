import gleam/int
import gleam/list
import gleam/order
import gleam/result
import gleam/string
import gleeunit/should

/// Part 2
// parse the input line by line
// the format is lxwxh, separated by 'x'
// calculate the surface area with the formula 2lw, 2wh, 2hl
// keep the area of the smallest side
// sum up the area of the calculated surface area and the area of the smallest side

pub fn part_2_test() {
  [
    #("2x3x4", 34),
    #("1x1x10", 14),
  ]
  |> list.each(fn(a) {
    let #(input, expected) = a

    calc_part_2(input: input)
    |> should.equal(expected)
  })
}

fn calc_part_2(input input: String) {
  let assert Ok(dimensions) =
    input
    |> string.split("x")
    |> get_dimensions()

  calc_volume(dimensions) + calc_min_perimeter(dimensions)
}

fn calc_volume(dimensions dimensions: #(Int, Int, Int)) {
  let #(l, w, h) = dimensions

  { l * w * h }
}

/// Calculate Minimum Area
// calculate lw
// calculate wh
// calculate hl
// compare lw and wh, take the smaller
// compare wh and hl, take the smaller
fn calc_min_perimeter(dimensions dimensions: #(Int, Int, Int)) {
  let #(l, w, h) = dimensions

  let lw_perimeter = {
    2 * { l + w }
  }
  let wh_perimeter = {
    2 * { w + h }
  }
  let hl_perimeter = {
    2 * { h + l }
  }

  let smaller = int.compare(lw_perimeter, wh_perimeter)

  case smaller {
    order.Lt | order.Eq -> {
      let smallest = int.compare(lw_perimeter, hl_perimeter)

      case smallest {
        order.Eq | order.Lt -> {
          lw_perimeter
        }
        order.Gt -> {
          hl_perimeter
        }
      }
    }
    order.Gt -> {
      let smallest = int.compare(wh_perimeter, hl_perimeter)

      case smallest {
        order.Eq | order.Lt -> {
          wh_perimeter
        }
        order.Gt -> {
          hl_perimeter
        }
      }
    }
  }
}

// Get length width and height from input
// assuming the format lxwxh
fn get_dimensions(string_list string_list: List(String)) {
  case string_list {
    [length, width, height] -> {
      Ok(#(
        result.unwrap(int.parse(length), 0),
        result.unwrap(int.parse(width), 0),
        result.unwrap(int.parse(height), 0),
      ))
    }
    _ -> Error("List has length more than 3")
  }
}

pub fn min_perimeter_test() {
  [
    #("2x3x4", 10),
    #("1x1x10", 4),
  ]
  |> list.each(fn(a) {
    let #(input, expected) = a

    let assert Ok(dimensions) =
      input
      |> string.split("x")
      |> get_dimensions()

    calc_min_perimeter(dimensions)
    |> should.equal(expected)
  })
}
