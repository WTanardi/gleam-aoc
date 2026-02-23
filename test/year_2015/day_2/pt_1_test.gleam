import gleam/int
import gleam/list
import gleam/order
import gleam/result
import gleam/string
import gleeunit/should

/// Part 1
// parse the input line by line
// the format is lxwxh, separated by 'x'
// calculate the surface area with the formula 2lw, 2wh, 2hl
// keep the area of the smallest side
// sum up the area of the calculated surface area and the area of the smallest side

pub fn part_1_test() {
  [
    #("2x3x4", 58),
    #("1x1x10", 43),
  ]
  |> list.each(fn(a) {
    let #(input, expected) = a

    calc_part_1(input: input)
    |> should.equal(expected)
  })
}

fn calc_part_1(input input: String) {
  let assert Ok(dimensions) =
    input
    |> string.split("x")
    |> get_dimensions()

  calc_total_area(dimensions) + calc_min_area(dimensions)
}

fn calc_total_area(dimensions dimensions: #(Int, Int, Int)) {
  let #(l, w, h) = dimensions

  int.sum([
    { 2 * l * w },
    { 2 * w * h },
    { 2 * l * h },
  ])
}

/// Calculate Minimum Area
// calculate lw
// calculate wh
// calculate hl
// compare lw and wh, take the smaller
// compare wh and hl, take the smaller
fn calc_min_area(dimensions dimensions: #(Int, Int, Int)) {
  let #(l, w, h) = dimensions

  let lw_area = {
    l * w
  }
  let wh_area = {
    w * h
  }
  let hl_area = {
    h * l
  }

  let smaller = int.compare(lw_area, wh_area)

  case smaller {
    order.Lt | order.Eq -> {
      let smallest = int.compare(lw_area, hl_area)

      case smallest {
        order.Eq | order.Lt -> {
          lw_area
        }
        order.Gt -> {
          hl_area
        }
      }
    }
    order.Gt -> {
      let smallest = int.compare(wh_area, hl_area)

      case smallest {
        order.Eq | order.Lt -> {
          wh_area
        }
        order.Gt -> {
          hl_area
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

pub fn min_area_test() {
  [
    #("2x3x4", 6),
    #("1x1x10", 1),
  ]
  |> list.each(fn(a) {
    let #(input, expected) = a

    let assert Ok(dimensions) =
      input
      |> string.split("x")
      |> get_dimensions()

    calc_min_area(dimensions)
    |> should.equal(expected)
  })
}
