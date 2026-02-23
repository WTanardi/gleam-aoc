import gleam/io
import year_2015/day_2/day_2

pub fn main() -> Nil {
  io.println("Start\n")

  io.print("Password: ")
  day_2.part_2()

  io.println("\n\nDone")
}
