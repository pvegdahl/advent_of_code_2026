defmodule AdventOfCode2026.Day04 do
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    lines
    |> Enum.map(&barcode_cost/1)
    |> Enum.sum()
  end

  def barcode_cost(barcode) do
    barcode_chars = String.graphemes(barcode)

    1..Enum.count(barcode_chars)
    |> Stream.filter(fn pattern_size -> pattern_matches?(barcode_chars, List.duplicate("?", pattern_size)) end)
    |> Enum.at(0)
  end

  def pattern_matches?([], _pattern), do: true

  def pattern_matches?([barcode_head | barcode_tail], [barcode_head | pattern_tail] = _pattern) do
    pattern_matches?(barcode_tail, pattern_tail ++ [barcode_head])
  end

  def pattern_matches?([barcode_head | barcode_tail], ["?" | pattern_tail] = _pattern) do
    pattern_matches?(barcode_tail, pattern_tail ++ [barcode_head])
  end

  def pattern_matches?(["?" | barcode_tail], [pattern_head | pattern_tail] = _pattern) do
    pattern_matches?(barcode_tail, pattern_tail ++ [pattern_head])
  end

  def pattern_matches?(_barcode, _pattern), do: false

  def part_b(lines) do
    lines
    |> Enum.join()
    |> barcode_cost()
  end

  def a() do
    Helpers.file_to_lines!("inputs/day04.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day04.txt")
    |> part_b()
  end
end
