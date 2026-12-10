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

  def score_grid(grid) do
    grid
    |> Enum.map(fn {position, trace} -> position_factor(position) * trace_time(trace) end)
    |> Enum.sum()
  end

  defp position_factor({x, y}), do: 1 + y + 1000 * x

  def trace_time("|"), do: 2
  def trace_time("-"), do: 3
  def trace_time("F"), do: 5
  def trace_time("7"), do: 7
  def trace_time("L"), do: 11
  def trace_time("J"), do: 13
  def trace_time(_), do: 0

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
