import gleam/io
import year_2015/day_1/day_1

pub fn main() -> Nil {
  io.println("Start\n")

  io.print("Password: ")
  day_1.part_2()

  io.println("\n\nDone")
}
