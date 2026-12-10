defmodule AdventOfCode2026.Day09 do
  alias AdventOfCode2026.Grid
  alias AdventOfCode2026.Helpers

  def part_a(_lines) do
    -1
  end

  def parse_grid(lines) do
    Grid.parse_string_grid(lines, [])
    |> Helpers.reverse_map_of_lists()
    |> Map.new(fn {key, [value]} -> {key, value} end)
  end

  def part_b(_lines) do
    -1
  end

  def a() do
    Helpers.file_to_lines!("inputs/day09.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day09.txt")
    |> part_b()
  end
end
