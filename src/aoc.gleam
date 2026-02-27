import gleam/io
import year_2015/day_4/day_4

pub fn main() -> Nil {
  io.println("Start\n")

  io.print("Password: ")
  day_4.part_1()

  io.println("\n\nDone")
}
