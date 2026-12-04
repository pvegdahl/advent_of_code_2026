defmodule AdventOfCode2026.Day03 do
  alias AdventOfCode2026.Grid
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    {x_size, y_size} = Grid.grid_dimensions(lines)

    lines
    |> Grid.parse_string_grid()
    |> Map.get("#")
    |> count_at_slope(x_size, y_size)
  end

  defp count_at_slope(grid, x_size, y_size, slope \\ {1, 0}) do
    grid
    |> Enum.map(fn point ->
      generate_partner_points(point, grid, x_size, y_size, slope)
      |> Enum.map(&{point, &1})
      |> Enum.count(fn points -> pair_defines_square_in_grid?(points, grid) end)
    end)
    |> Enum.sum()
  end

  defp generate_partner_points(point, grid, x_size, y_size, {dx, dy} = _slope) do
    Stream.iterate(point, fn {x, y} -> {x + dx, y + dy} end)
    |> Stream.drop(1)
    |> Enum.take_while(fn {x, y} -> x < x_size and y < y_size end)
    |> Enum.filter(&MapSet.member?(grid, &1))
  end

  defp pair_defines_square_in_grid?({{x0, y0} = _point0, {x1, y1} = _point1}, grid) do
    dx = x1 - x0
    dy = y1 - y0

    point2 = {x0 - dy, y0 + dx}
    point3 = {x1 - dy, y1 + dx}

    MapSet.member?(grid, point2) && MapSet.member?(grid, point3)
  end

  def part_b(lines) do
    {x_size, y_size} = Grid.grid_dimensions(lines)

    grid =
      lines
      |> Grid.parse_string_grid()
      |> Map.get("#")

    calculate_slopes(x_size, y_size)
    |> Helpers.async_chunks(fn chunk -> Enum.map(chunk, &count_at_slope(grid, x_size, y_size, &1)) end)
    |> Enum.sum()
  end

  defp calculate_slopes(x_size, y_size) do
    max_slope = min(x_size, y_size)

    slopes0 =
      for dx <- 2..max_slope, dy <- 1..(dx - 1) do
        {dx, dy}
      end

    slopes1 =
      for dy <- 2..max_slope, dx <- 1..(dy - 1) do
        {dx, dy}
      end

    ([{1, 0}, {1, 1}] ++ slopes0 ++ slopes1)
    |> Enum.map(&simplify_slope/1)
    |> MapSet.new()
  end

  defp simplify_slope({dx, dy}) do
    gcd = Integer.gcd(dx, dy)
    {div(dx, gcd), div(dy, gcd)}
  end

  def a() do
    Helpers.file_to_lines!("inputs/day03.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day03.txt")
    |> part_b()
  end
end
