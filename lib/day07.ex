defmodule AdventOfCode2026.Day07 do
  alias AdventOfCode2026.Helpers
  alias AdventOfCode2026.Cache

  def part_a(lines) do
    lines
    |> parse_input()
    |> find("SHOVEL")
  end

  def part_b(lines) do
    lines
    |> parse_input()
    |> find("X")
  end

  def parse_input(lines) do
    lines
    |> Enum.map(&String.split/1)
    |> Enum.map(&decode_line/1)
    |> Enum.group_by(&elem(&1, 0), &elem(&1, 1))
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
    {:ok, cache} = Cache.init()
    find(map, target, MapSet.new(), cache)
  end

  defp find(map, target, seen, cache) do
    cond do
      Cache.has_key?(cache, target) ->
        Cache.get(cache, target)

      MapSet.member?(seen, target) ->
        nil

      true ->
        updated_seen = MapSet.put(seen, target)
        instructions = Map.get(map, target)

        result =
          Stream.map(instructions, &search(map, &1, updated_seen, cache)) |> Stream.reject(&is_nil/1) |> Enum.at(0)

        Cache.put(cache, target, result)
        result
    end
  end

  defp search(_map, {:at, coordinates}, _seen, _cache), do: coordinates
  defp search(map, {:from, source, offset}, seen, cache), do: find(map, source, seen, cache) |> add_coordinates(offset)

  defp search(map, {:between, source0, source1}, seen, cache) do
    coordinates0 = find(map, source0, seen, cache)
    coordinates1 = find(map, source1, seen, cache)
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
    |> then(fn {x, y} -> "#{x},#{y}" end)
  end
end
