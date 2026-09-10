import gleam/list
import gleam/string
import gleeunit/should

type Behavior {
  Nice
  Naughty
}

pub fn part_1_test() {
  [
    #("ugknbfddgicrmopn", Nice),
    #("aaa", Nice),
    #("jchzalrnumimnmhp", Naughty),
    #("haegwjzuvuyypxyu", Naughty),
    #("dvszwmarrgswjxmb", Naughty),
  ]
  |> list.each(fn(a) {
    let #(input, expected) = a

    check_behavior(input)
    |> should.equal(expected)
  })
}

fn check_behavior(input_string: String) -> Behavior {
  echo input_string
  echo check_contains_three_vowels(input_string)
  echo check_doesnt_contain_forbidden(input_string)
  echo check_consecutive_duplicate(input_string)

  case
    check_contains_three_vowels(input_string)
    && check_doesnt_contain_forbidden(input_string)
    && check_consecutive_duplicate(input_string)
  {
    True -> Nice
    False -> Naughty
  }
}

fn check_contains_three_vowels(input_string: String) -> Bool {
  let vowel_count =
    input_string
    |> string.to_graphemes
    |> list.filter(fn(char) { list.contains(["a", "e", "i", "o", "u"], char) })
    |> list.length

  case vowel_count >= 3 {
    True -> True
    False -> False
  }
}

fn check_doesnt_contain_forbidden(input_string: String) -> Bool {
  !string.contains(input_string, "ab")
  && !string.contains(input_string, "cd")
  && !string.contains(input_string, "pq")
  && !string.contains(input_string, "xy")
}

fn check_consecutive_duplicate(input_string: String) -> Bool {
  echo input_string
  let string_list = string.to_graphemes(input_string)

  case string_list {
    [first, second] if first == second -> True
    [first, second, _] if first == second -> True
    [first, second, rest] if first != second ->
      check_consecutive_duplicate(second <> rest)
    _ -> False
  }
}
