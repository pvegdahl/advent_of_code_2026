defmodule AdventOfCode2026.Day06 do
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    lines
    |> build_relationships()
    |> Stream.iterate(&prune_corners_and_edges/1)
    |> Stream.drop_while(&(map_size(&1) > 1))
    |> Enum.at(0)
    |> Enum.at(0)
    |> elem(0)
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

  # This approach assumes that the input is a square. If the input is a rectangle, then I'll get an error and have to
  # add a bit more logic.
  defp prune_corners_and_edges(relationships) do
    neighbors = group_by_neighbors(relationships)
    corners = Map.get(neighbors, 2, [])
    edges = Map.get(neighbors, 3, [])
    nodes_to_drop = Enum.concat(corners, edges)
    nodes_to_drop_set = MapSet.new(nodes_to_drop)

    relationships
    |> Map.drop(nodes_to_drop)
    |> Map.new(fn {key, values} -> {key, MapSet.difference(values, nodes_to_drop_set)} end)
  end

  def part_b(_lines, _anchors, _target) do
    -1
  end

  def a() do
    Helpers.file_to_lines!("inputs/day06.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day06.txt")
    |> part_b(%{1 => {47, 30}, 2 => {29, 59}, 3 => {56, 35}}, 2026)
  end
end
