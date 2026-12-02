defmodule AdventOfCode2026.Day02Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day02

  test "Day02 part A example" do
    assert Day02.part_a(["obbvb"]) == 16
    assert Day02.part_a(["roygbv"]) == 11
    assert Day02.part_a(["vbgyor"]) == 30
    assert Day02.part_a(["vvvvvv"]) == 35
  end

  defp example_input() do
    """
    TODO
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day02 part B example" do
    assert Day02.part_b(example_input()) == 42
  end
end
