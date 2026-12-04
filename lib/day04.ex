defmodule AdventOfCode2026.Day04 do
  alias AdventOfCode2026.Helpers

  def part_a(_lines) do
    -1
  end

  def barcode_cost(barcode) do
    3
  end

  def part_b(_lines) do
    -1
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
