defmodule AdventOfCode2026.Day08Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day08

  test "Day08 part A example" do
    assert Day08.part_a(example_input()) == "dceacbed"
  end

  test "parse_input" do
    assert Day08.parse_input(example_input()) == %{seed: "abcde", start: 59, length: 8}
  end

  describe "one_iteration/2" do
    for {string, i, expected} <- [
          {"abcde", 0, "abcdea"},
          {"abcdea", 1, "abcdeacb"},
          {"abcdeacb", 2, "abcdeacbedc"}
        ] do
      @string string
      @i i
      @expected expected

      test "\"#{@string}\", #{@i} -> \"#{@expected}\"" do
        assert Day08.one_iteration(@string, @i) == @expected
      end
    end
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

  test "Day08 part B example" do
    assert Day08.part_b(example_input()) == "edebcaac"
  end
end
