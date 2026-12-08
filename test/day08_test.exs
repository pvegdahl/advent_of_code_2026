defmodule AdventOfCode2026.Day08Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day08

  test "Day08 part A example" do
    assert Day08.part_a(example_input()) == "dceacbed"
  end

  test "parse_input" do
    assert Day08.parse_input(example_input()) == %{seed: "abcde", start: 60, length: 8}
  end

  defp example_input() do
    """
    Seed: abcde
    Password start: 60
    Password length: 8
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day08 part B example" do
    assert Day08.part_b(example_input()) == 42
  end
end
