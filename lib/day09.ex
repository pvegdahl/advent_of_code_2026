defmodule AdventOfCode2026.Day09 do
  alias AdventOfCode2026.Grid
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    lines
    |> parse_grid()
    |> fill_grid()
    |> score_grid()
  end

  def parse_grid(lines) do
    Grid.parse_string_grid(lines, [])
    |> Helpers.reverse_map_of_lists()
    |> Map.new(fn {key, [value]} -> {key, value} end)
  end

  defp fill_grid(%{} = grid) do
    missing =
      grid
      |> Enum.filter(fn {_location, trace} -> trace == "." end)
      |> Enum.map(fn {location, _trace} -> location end)
      |> MapSet.new()

    {grid, missing}
    |> Stream.iterate(&fill_grid/1)
    |> Stream.drop(50)
    |> Enum.at(0)
    |> elem(0)
  end

  defp fill_grid({%{} = grid, missing}) do
    new_traces =
      missing
      |> Enum.map(&{&1, infer_trace(grid, &1)})
      |> Enum.reject(fn {_location, trace} -> trace == "." end)
      |> Map.new()

    no_longer_missing =
      new_traces
      |> Map.keys()
      |> MapSet.new()

    new_missing = MapSet.difference(missing, no_longer_missing)
    new_grid = Map.merge(grid, new_traces)

    {new_grid, new_missing}
  end

  def infer_trace(grid, location) do
    neighbors =
      location
      |> Grid.candidate_neighbors()
      |> Enum.map(&Map.get(grid, &1, "#"))
      |> then(fn [w, e, n, s] -> %{north: north(n), east: east(e), south: south(s), west: west(w)} end)

    not_blocked =
      neighbors
      |> Enum.filter(fn {_direction, state} -> state != :blocked end)
      |> Enum.map(fn {direction, _state} -> direction end)
      |> Enum.sort()

    connected =
      neighbors
      |> Enum.filter(fn {_direction, state} -> state == :connected end)
      |> Enum.map(fn {direction, _state} -> direction end)
      |> Enum.sort()

    cond do
      Enum.count(not_blocked) == 2 -> connect(not_blocked)
      Enum.count(connected) == 2 -> connect(connected)
      true -> "."
    end
  end

  defp west("."), do: :unknown
  defp west("-"), do: :connected
  defp west("F"), do: :connected
  defp west("L"), do: :connected
  defp west(_), do: :blocked

  defp east("."), do: :unknown
  defp east("-"), do: :connected
  defp east("7"), do: :connected
  defp east("J"), do: :connected
  defp east(_), do: :blocked

  defp north("."), do: :unknown
  defp north("|"), do: :connected
  defp north("7"), do: :connected
  defp north("F"), do: :connected
  defp north(_), do: :blocked

  defp south("."), do: :unknown
  defp south("|"), do: :connected
  defp south("L"), do: :connected
  defp south("J"), do: :connected
  defp south(_), do: :blocked

  # sorted order: e, n, s, w
  defp connect([:east, :north]), do: "L"
  defp connect([:east, :south]), do: "F"
  defp connect([:east, :west]), do: "-"
  defp connect([:north, :south]), do: "|"
  defp connect([:north, :west]), do: "J"
  defp connect([:south, :west]), do: "7"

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
