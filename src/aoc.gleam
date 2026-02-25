import gleam/io
import year_2015/day_3/day_3

pub fn main() -> Nil {
  io.println("Start\n")

  io.print("Password: ")
  day_3.part_2()

  io.println("\n\nDone")
}
