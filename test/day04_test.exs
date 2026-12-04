defmodule AdventOfCode2026.Day04Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day04
  alias AdventOfCode2026.Queue

  test "Day04 part A example" do
    assert Day04.part_a(example_input_a()) == 16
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
        pattern_queue = Queue.new() |> Queue.push_many(@pattern)
        assert Day04.pattern_matches?(@barcode, pattern_queue) == @expected
      end
    end
  end

  defp example_input_a() do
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

  test "Day04 part B example" do
    assert Day04.part_b(example_input_b()) == 16
  end

  defp example_input_b() do
    """
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end
end
