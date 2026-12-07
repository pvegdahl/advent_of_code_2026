defmodule AdventOfCode2026.Day07 do
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    lines
    |> parse_input()
    |> simplify_all()
    |> Map.get("SHOVEL")
  end

  def part_b(lines) do
    lines
    |> parse_input()
    |> simplify_all()
    |> Map.get("X")
  end

  def parse_input(lines) do
    lines
    |> Enum.map(&String.split/1)
    |> Enum.flat_map(&decode_line/1)
    |> Enum.group_by(&elem(&1, 0), &elem(&1, 1))
    |> Map.new(fn {key, value} -> {key, Enum.sort(value)} end)
  end

  defp decode_line([target, "is", "at", coordinates_string]) do
    [{target, {:at, parse_coordinates(coordinates_string)}}]
  end

  defp decode_line([target, "is", offset_string, "from", source]) do
    [{target, {:from, source, parse_coordinates(offset_string)}}]
  end

  defp decode_line([target, "is", "between", source0, "and", source1]) do
    [{target, {:between, source0, source1}}, {source0, {:line, target, source1}}, {source1, {:line, target, source0}}]
  end

  defp parse_coordinates(coordinates_string) do
    coordinates_string |> String.split(",") |> Enum.map(&String.to_integer/1) |> List.to_tuple()
  end

  defp add_coordinates({x0, y0}, {x1, y1}), do: {x0 + x1, y0 + y1}

  defp simplify_all(unsimplified) do
    {final_s, final_u} =
      {%{}, unsimplified}
      |> simplify_at_all()
      |> Stream.iterate(fn {_simplified, _unsimplified} = acc ->
        acc
        |> simplify_from_all()
        |> simplify_between_all()
        |> simplify_line_all()
      end)
      # It will require at most one iteration per element of unsimplified. This is me being lazy and not checking for the
      # no change case.
      |> Stream.drop(Enum.count(unsimplified))
      |> Enum.at(0)

    IO.inspect(final_u, limit: :infinity, label: :unsimplified)
    IO.inspect(final_s, limit: :infinity, label: :simplified)

    final_s |> elem(0)
  end

  defp simplify_at_all(state), do: simplify_all(state, &simplify_at/2)

  defp simplify_all({simplified, unsimplified}, func) do
    {new_simplified, updated_unsimplified} =
      unsimplified
      |> Enum.map(&func.(&1, simplified))
      |> Enum.split_with(&simplified?/1)

    updated_simplified = Map.merge(simplified, Map.new(new_simplified))

    {Map.new(updated_simplified), updated_unsimplified}
  end

  defp simplified?({_key, {_, _}}), do: true
  defp simplified?({_key, _value}), do: false

  defp simplify_at({key, mappings}, _simplified) do
    at_mapping = Enum.find(mappings, &(elem(&1, 0) == :at))

    if is_nil(at_mapping) do
      {key, mappings}
    else
      {key, elem(at_mapping, 1)}
    end
  end

  defp simplify_from_all(state), do: simplify_all(state, &simplify_from/2)

  defp simplify_from({key, mappings}, simplified) do
    from_mapping =
      mappings
      |> Stream.filter(&(elem(&1, 0) == :from))
      |> Stream.filter(fn {:from, source, _offset} -> Map.has_key?(simplified, source) end)
      |> Enum.at(0)

    if is_nil(from_mapping) do
      {key, mappings}
    else
      {:from, source, offset} = from_mapping
      {key, add_coordinates(Map.get(simplified, source), offset)}
    end
  end

  defp simplify_between_all(state), do: simplify_all(state, &simplify_between/2)

  defp simplify_between({key, mappings}, simplified) do
    between_mapping =
      mappings
      |> Stream.filter(&(elem(&1, 0) == :between))
      |> Stream.filter(fn {:between, source0, _source1} -> Map.has_key?(simplified, source0) end)
      |> Stream.filter(fn {:between, _source0, source1} -> Map.has_key?(simplified, source1) end)
      |> Enum.at(0)

    if is_nil(between_mapping) do
      {key, mappings}
    else
      {:between, source0, source1} = between_mapping
      coordinates0 = Map.get(simplified, source0)
      coordinates1 = Map.get(simplified, source1)
      {x, y} = add_coordinates(coordinates0, coordinates1)
      {key, {div(x, 2), div(y, 2)}}
    end
  end

  defp simplify_line_all(state), do: simplify_all(state, &simplify_line/2)

  defp simplify_line({key, mappings}, simplified) do
    line_mapping =
      mappings
      |> Stream.filter(&(elem(&1, 0) == :line))
      |> Stream.filter(fn {:line, source0, _source1} -> Map.has_key?(simplified, source0) end)
      |> Stream.filter(fn {:line, _source0, source1} -> Map.has_key?(simplified, source1) end)
      |> Enum.at(0)

    if is_nil(line_mapping) do
      {key, mappings}
    else
      {:line, source0, source1} = line_mapping
      {x0, y0} = Map.get(simplified, source0)
      {x1, y1} = Map.get(simplified, source1)
      {key, {2 * x0 - x1, 2 * y0 - y1}}
    end
  end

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
