defmodule AdventOfCode2026.Day06 do
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    build_relationships(lines)
  end

  def build_relationships(lines) do
    lines
    |> Enum.map(&parse_line/1)
    |> Enum.flat_map(&expand_relationship/1)
    |> Enum.uniq()
    |> Enum.group_by(&elem(&1, 0), &elem(&1, 1))
    |> Map.new(fn {key, values} -> {key, MapSet.new(values)} end)
  end

  defp parse_line(line) do
    [source, unsplit_targets] = String.split(line, "-")
    targets = unsplit_targets |> String.split(",") |> Enum.map(&String.to_integer/1)
    {String.to_integer(source), targets}
  end

  defp expand_relationship({source, targets}) do
    Enum.flat_map(targets, fn target -> [{source, target}, {target, source}] end)
  end

  def group_by_neighbors(relationships) do
    relationships
    |> Enum.group_by(fn {_key, values} -> MapSet.size(values) end, fn {key, _values} -> key end)
    |> Map.new(fn {key, values} -> {key, MapSet.new(values)} end)
  end

  def part_b(_lines) do
    -1
  end

  def a() do
    Helpers.file_to_lines!("inputs/day06.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day06.txt")
    |> part_b()
  end
end
