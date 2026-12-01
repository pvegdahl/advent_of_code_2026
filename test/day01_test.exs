defmodule AdventOfCode2026.Day01Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day01

  test "Day01 part A example" do
    assert Day01.part_a(example_input()) == 186_276
  end

  defp example_input() do
    """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day01 part B example" do
    assert Day01.part_b(example_input()) == 42
  end
end
