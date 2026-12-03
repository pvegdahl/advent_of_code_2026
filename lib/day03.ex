defmodule AdventOfCode2026.Day03 do
  alias AdventOfCode2026.Grid
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    {x_size, y_size} = Grid.grid_dimensions(lines)

    grid =
      lines
      |> Grid.parse_string_grid()
      |> Map.get("#")

    0..(y_size - 2)
    |> Enum.map(&count_one_row(grid, &1, x_size))
    |> Enum.sum()
  end

  defp count_one_row(grid, row, x_size) do
    0..(x_size - 1)
    |> Enum.map(&{&1, row})
    |> Enum.filter(&MapSet.member?(grid, &1))
    |> Enum.sort()
    |> pairs()
    |> Enum.filter(&pair_defines_square_in_grid?(&1, grid))
    |> Enum.count()
  end

  defp pairs(list) do
    tuple = List.to_tuple(list)
    size = tuple_size(tuple)

    if size < 2 do
      []
    else
      for i <- 0..(size - 2), j <- (i + 1)..(size - 1) do
        {elem(tuple, i), elem(tuple, j)}
      end
    end
  end

  defp pair_defines_square_in_grid?({{x0, y0}, {x1, y0}}, grid) do
    distance = x1 - x0
    y1 = y0 + distance
    MapSet.member?(grid, {x0, y1}) && MapSet.member?(grid, {x1, y1})
  end

  def part_b(_lines) do
    -1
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
