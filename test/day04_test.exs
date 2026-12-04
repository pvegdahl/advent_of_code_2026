defmodule AdventOfCode2026.Day04Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day04

  test "Day04 part A example" do
    assert Day04.part_a(example_input()) == 16
  end

  describe "barcode_cost/1" do
    for {input, expected} <- [
          {"rgbrgbrgbr", 3},
          {"?rv", 2},
          {"o??v???y", 5},
          {"??bg?v??", 4},
          {"??b?????", 1},
          {"???", 1}
        ] do
      @input input
      @expected expected

      test "#{@input}" do
        assert Day04.barcode_cost(@input) == @expected
      end
    end
  end

  describe "pattern_matches?/1" do
    for {barcode, pattern, expected} <- [
          {["r"], ["r"], true},
          {["r"], ["b"], false},
          {["r", "g", "b", "r", "g", "b", "r", "g", "b", "r"], ["r", "g", "b"], true},
          {["r", "g", "b", "r", "g", "b", "r", "g", "b", "r"], ["?", "?", "?"], true},
          {["a", "b", "c", "d"], ["?"], false},
          {["a", "b", "c", "d"], ["?", "?", "?", "?"], true},
          {["?", "?", "?", "d"], ["d"], true},
          {["?", "?", "?", "d"], ["?"], true},
          {["?", "?", "?", "d"], ["a"], false}
        ] do
      @barcode barcode
      @pattern pattern
      @expected expected

      test "Does \"#{@pattern}\" match \"#{@barcode}\"" do
        assert Day04.pattern_matches?(@barcode, @pattern) == @expected
      end
    end
  end

  defp example_input() do
    """
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day04 part B example" do
    assert Day04.part_b(example_input()) == 42
  end
end
