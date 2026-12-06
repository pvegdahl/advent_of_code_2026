defmodule AdventOfCode2026.Day06Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day06

  test "Day06 part A example" do
    assert Day06.part_a(example_input()) == 6
  end

  defp example_input() do
    """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day06 part B example" do
    assert Day06.part_b(example_input()) == 42
  end
end
