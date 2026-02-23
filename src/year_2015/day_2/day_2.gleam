import gleam/int
import gleam/io
import gleam/list
import gleam/order
import gleam/result
import gleam/string
import simplifile

pub fn part_1() {
  let assert Ok(input) = simplifile.read("src/year_2015/day_2/input.txt")

  let input_list =
    input
    |> string.trim()
    |> string.split("\n")

  int.sum(list.map(input_list, calc_part_1))
  |> int.to_string()
  |> io.print()
}

/// Part 1
// parse the input line by line
// the format is lxwxh, separated by 'x'
// calculate the surface area with the formula 2lw, 2wh, 2hl
// keep the area of the smallest side
// sum up the area of the calculated surface area and the area of the smallest side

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

/// Part 2
// parse the input line by line
// the format is lxwxh, separated by 'x'
// calculate the cubic volume with the formula w*l*h
// calculate perimeter of each side with formula 2*sides
// keep the perimeter of the smallest side
// sum up the volume of the cuboid and the perimeter of the smallest side

pub fn part_2() {
  let assert Ok(input) = simplifile.read("src/year_2015/day_2/input.txt")

  let input_list =
    input
    |> string.trim()
    |> string.split("\n")

  int.sum(list.map(input_list, calc_part_2))
  |> int.to_string()
  |> io.print()
}

fn calc_part_2(input input: String) {
  let assert Ok(dimensions) =
    input
    |> string.trim()
    |> string.split("x")
    |> get_dimensions()

  calc_volume(dimensions) + calc_min_perimeter(dimensions)
}

fn calc_volume(dimensions dimensions: #(Int, Int, Int)) {
  let #(l, w, h) = dimensions

  { l * h * w }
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
