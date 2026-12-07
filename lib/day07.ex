defmodule AdventOfCode2026.Day07 do
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    lines
    |> parse_input()
    |> find("SHOVEL")
  end

  def part_b(_lines) do
    -1
  end

  def parse_input(lines) do
    lines
    |> Enum.map(&String.split/1)
    |> Map.new(&decode_line/1)
  end

  defp decode_line([target, "is", "at", coordinates_string]) do
    {target, {:at, parse_coordinates(coordinates_string)}}
  end

  defp decode_line([target, "is", offset_string, "from", source]) do
    {target, {:from, source, parse_coordinates(offset_string)}}
  end

  defp decode_line([target, "is", "between", source0, "and", source1]) do
    {target, {:between, source0, source1}}
  end

  defp parse_coordinates(coordinates_string) do
    coordinates_string |> String.split(",") |> Enum.map(&String.to_integer/1) |> List.to_tuple()
  end

  defp find(map, target) do
    instruction = Map.get(map, target)
    search(map, instruction)
  end

  defp search(_map, {:at, coordinates}), do: coordinates
  defp search(map, {:from, source, offset}), do: find(map, source) |> add_coordinates(offset)

  defp search(map, {:between, source0, source1}) do
    coordinates0 = find(map, source0)
    coordinates1 = find(map, source1)
    {x, y} = add_coordinates(coordinates0, coordinates1)
    {div(x, 2), div(y, 2)}
  end

  defp add_coordinates({x0, y0}, {x1, y1}), do: {x0 + x1, y0 + y1}

  def a() do
    Helpers.file_to_lines!("inputs/day07.txt")
    |> part_a()
    |> then(fn {x, y} -> "#{x},#{y}" end)
  end

  def b() do
    Helpers.file_to_lines!("inputs/day07.txt")
    |> part_b()
  end
end
