defmodule AdventOfCode2026.Day05Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day05

  test "Day05 part A example" do
    assert Day05.part_a(example_input()) == 4268
  end

  defp example_input() do
    """
    [9] [*9] [/2] [1->9] [oct] [bksp]
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day05 part B example" do
    assert Day05.part_b(example_input()) == 42
  end
end
