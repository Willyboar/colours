import colours
import gleeunit
import gleeunit/should

pub fn main() {
  gleeunit.main()
}

// Testing foreground colour
pub fn fg_colour_test() {
  colours.fgmagenta("magenta fg")
  |> should.equal("\u{001b}[38;5;5mmagenta fg\u{001b}[0m")
}

// Testing background colour
pub fn bg_colour_test() {
  colours.bgmagenta("magenta bg")
  |> should.equal("\u{001b}[48;5;5mmagenta bg\u{001b}[0m")
}

// Testing text effect
pub fn text_effect_test() {
  colours.strikethrough("strikethrough text")
  |> should.equal("\u{001b}[9mstrikethrough text\u{001b}[0m")
}

pub fn rgb_test() {
  colours.fg_rgb("rgb color", 255, 51, 255)
  |> should.equal("\u{001b}[38;2;255;51;255mrgb color\u{001b}[0m")
}

pub fn caller_whitespace_test() {
  colours.bold("  padded  ")
  |> should.equal("\u{001b}[1m  padded  \u{001b}[0m")
}

pub fn background_rgb_test() {
  colours.bg_rgb("rgb color", 20, 2, 0)
  |> should.equal("\u{001b}[48;2;20;2;0mrgb color\u{001b}[0m")
}

pub fn palette_twenty_test() {
  colours.fgblue3("blue")
  |> should.equal("\u{001b}[38;5;20mblue\u{001b}[0m")

  colours.bgblue3("blue")
  |> should.equal("\u{001b}[48;5;20mblue\u{001b}[0m")
}
