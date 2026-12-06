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

  def part_b(lines, anchors, target) do
    id_to_point =
      lines
      |> build_relationships()
      |> build_grid()
      |> Map.new(fn {point, id} -> {id, point} end)

    ids_i_care_about = [target | Map.keys(anchors)]

    Map.take(id_to_point, ids_i_care_about)
    |> grid_permutations()
    |> Stream.map(&align(&1, anchors))
    |> Stream.filter(&grid_matches_anchors?(&1, anchors))
    |> Enum.at(0)
    |> Map.get(target)
  end

  def build_grid(relationships) do
    grid_size = relationships |> map_size() |> :math.sqrt() |> trunc()
    neighbors = group_by_neighbors(relationships)
    corners = Map.get(neighbors, 2)
    edges = Map.get(neighbors, 3)
    corners_and_edges = MapSet.union(corners, edges)

    # It doesn't really matter which corner you start on, but this gives me reproducibility for tests.
    first_corner = corners |> Enum.sort() |> List.first()

    # Again, sorting for testing. After the first 3 points are in, the rest becomes deterministic.
    [next0, next1] = Map.get(relationships, first_corner) |> Enum.sort()
    grid = %{{0, 0} => first_corner, {1, 0} => next0, {0, 1} => next1}

    not_seen =
      Map.keys(relationships)
      |> MapSet.new()
      |> MapSet.difference(MapSet.new([first_corner, next0, next1]))

    Stream.iterate({grid, not_seen, 2}, fn {grid0, not_seen0, next_diagonal} ->
      build_grid(relationships, grid0, not_seen0, corners_and_edges, grid_size, next_diagonal)
      |> then(fn {grid1, not_seen1} -> {grid1, not_seen1, next_diagonal + 1} end)
    end)
    |> Stream.drop_while(fn {_grid, not_seen1, _diagonal} -> !Enum.empty?(not_seen1) end)
    |> Enum.at(0)
    |> elem(0)
  end

  defp build_grid(relationships, grid, not_seen, corners_and_edges, grid_size, next_diagonal_value) do
    0..next_diagonal_value
    |> Enum.map(&{next_diagonal_value - &1, &1})
    |> Enum.filter(fn {x, y} -> x < grid_size and y < grid_size end)
    |> Enum.map(&{find_id_for_point(grid, not_seen, &1, relationships, corners_and_edges), &1})
    |> Enum.filter(fn {id, _point} -> !is_nil(id) end)
    |> Enum.reduce({grid, not_seen}, fn {id, point}, {grid0, not_seen0} ->
      {Map.put(grid0, point, id), MapSet.delete(not_seen0, id)}
    end)
  end

  defp find_id_for_point(grid, not_seen, {x, y} = _point, relationships, corners_and_edges) do
    candidates =
      grid
      |> Map.take([{x - 1, y}, {x, y - 1}])
      |> Enum.map(&Map.get(relationships, elem(&1, 1), MapSet.new()))
      |> intersect()
      |> MapSet.intersection(not_seen)
      |> Enum.to_list()

    case candidates do
      [] -> nil
      [candidate] -> candidate
      [_, _] -> candidates |> Enum.filter(&MapSet.member?(corners_and_edges, &1)) |> Enum.at(0)
    end
  end

  defp intersect([a]), do: a
  defp intersect([a, b]), do: MapSet.intersection(a, b)

  defp grid_permutations(grid) do
    grid
    |> Stream.iterate(&rotate_grid/1)
    |> Enum.take(4)
    |> Enum.flat_map(&[&1, flip_grid(&1)])
  end

  defp flip_grid(grid), do: Map.new(grid, fn {id, point} -> {id, flip(point)} end)
  defp flip({x, y}), do: {-x, y}

  defp rotate_grid(grid), do: Map.new(grid, fn {id, point} -> {id, rotate(point)} end)
  defp rotate({x, y}), do: {-y, x}

  defp align(grid, anchors) do
    {id, {x1, y1}} = Enum.at(anchors, 0)
    {x0, y0} = Map.get(grid, id)

    dx = x1 - x0
    dy = y1 - y0

    shift_grid(grid, {dx, dy})
  end

  defp shift_grid(grid, dxdy), do: Map.new(grid, fn {id, point} -> {id, shift(point, dxdy)} end)
  defp shift({x, y}, {dx, dy}), do: {x + dx, y + dy}

  defp grid_matches_anchors?(grid, anchors) do
    Enum.all?(anchors, fn {key, value} -> Map.get(grid, key) == value end)
  end

  def a() do
    Helpers.file_to_lines!("inputs/day06.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day06.txt")
    |> part_b(%{1 => {47, 30}, 2 => {29, 59}, 3 => {56, 35}}, 2026)
    |> then(fn {x, y} -> "#{x},#{y}" end)
  end
end
