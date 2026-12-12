defmodule AdventOfCode2026.Day10 do
  alias AdventOfCode2026.Grid
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    lines
    |> parse_lines()
    |> Enum.map(&grid_cost/1)
    |> Enum.product()
  end

  def parse_lines(lines) do
    lines
    |> Enum.chunk_by(fn line -> line == "" end)
    |> Enum.reject(fn chunk -> chunk == [""] end)
    |> Enum.map(&parse_one_grid/1)
  end

  defp parse_one_grid(grid_lines) do
    type_to_location = Grid.parse_string_grid(grid_lines, ["#"])

    grid =
      type_to_location
      |> Helpers.reverse_map_of_lists()
      |> Map.new(fn {key, [value]} -> {key, value} end)

    {Map.get(type_to_location, "@"), grid}
  end

  def grid_cost({starting_points, grid}) do
    starting_points
    |> Enum.map(&grid_cost_from_start(grid, &1))
    |> Enum.sum()
  end

  defp grid_cost_from_start(grid, start) do
    get_candidates = fn point -> point |> Grid.candidate_neighbors() |> Enum.filter(&Map.has_key?(grid, &1)) end
    goal? = fn point -> Map.get(grid, point) == "S" end

    {:ok, [^start | path]} = Helpers.breadth_first_search(start, get_candidates, goal?)

    Enum.count(path)
  end

  def part_b(_lines) do
    -1
  end

  def a() do
    Helpers.file_to_lines!("inputs/day10.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day10.txt")
    |> part_b()
  end
end
