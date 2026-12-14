defmodule AdventOfCode2026.Day11Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day11

  test "Day11 part A example" do
    assert Day11.part_a(example_input()) == 3545
  end

  test "parse_input/1" do
    assert Day11.parse_input(example_input() |> Enum.take(4)) == [
             {:+, 48, :<, 460},
             {1538, :-},
             {2109, :-, :>, 1055},
             {:+, 513}
           ]
  end

  defp example_input() do
    """
    acc = acc + 48 if acc < 460
    acc = 1538 - acc
    acc = 2109 - acc if acc > 1055
    acc = acc + 513
    acc = acc + -8 if acc > 1554
    acc = 3937 - acc
    acc = 4773 - acc if acc > 2385
    acc = acc + 1 if acc > 2380
    acc = 4765 - acc if acc < 2382
    acc = acc + -1 if acc < 2384
    acc = 4769 - acc if acc < 2385
    acc = acc + -359
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day11 part B example" do
    assert Day11.part_b(example_input()) == 42
  end
end
