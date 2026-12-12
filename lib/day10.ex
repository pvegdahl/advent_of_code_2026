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

  def grid_cost_b({starting_points, grid}) do
    get_candidates = fn points -> Enum.map([:north, :east, :south, :west], &move_all(points, grid, &1)) end
    goal? = fn points -> Enum.all?(points, fn point -> Map.get(grid, point) == "S" end) end

    starting_points_list = Enum.to_list(starting_points)

    {:ok, [^starting_points_list | path]} = Helpers.breadth_first_search(starting_points_list, get_candidates, goal?)

    Enum.count(path)
  end

  defp move_all(current_points, grid, direction) do
    Enum.map(current_points, &next_point(&1, grid, direction))
  end

  defp next_point(point, grid, direction) do
    possible_point = new_point(point, direction)

    if Map.has_key?(grid, possible_point) do
      possible_point
    else
      point
    end
  end

  defp new_point({x, y}, :north), do: {x, y - 1}
  defp new_point({x, y}, :east), do: {x + 1, y}
  defp new_point({x, y}, :south), do: {x, y + 1}
  defp new_point({x, y}, :west), do: {x - 1, y}

  def part_b(lines) do
    lines
    |> parse_lines()
    |> Enum.map(&grid_cost_b/1)
    |> Enum.product()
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
