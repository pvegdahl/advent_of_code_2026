defmodule AdventOfCode2026.Day09Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day09

  test "Day09 part A example" do
    assert Day09.part_a(example_input()) == 290521
  end

  defp example_input() do
    """
    ...#..
    ......
    F...F.
    L..7..
    ......
    ...#..
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day09 part B example" do
    assert Day09.part_b(example_input()) == 42
  end
end
