defmodule AdventOfCode2026.Day05 do
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    operations = parse_input(lines)

    [0]
    |> one_iteration(operations)
    |> one_iteration(operations)
    |> one_iteration(operations)
    |> Enum.sum()
  end

  def parse_input([line | _] = _lines) do
    String.split(line, " ")
    |> Enum.map(&String.trim_leading(&1, "["))
    |> Enum.map(&String.trim_trailing(&1, "]"))
    |> Enum.map(&parse_one/1)
  end

  defp parse_one("oct"), do: :oct
  defp parse_one("bksp"), do: :bksp

  defp parse_one(instruction) do
    case String.graphemes(instruction) do
      ["*", number] -> {:*, String.to_integer(number)}
      ["/", number] -> {:/, String.to_integer(number)}
      [number0, "-", ">", number1] -> {:->, String.to_integer(number0), String.to_integer(number1)}
      [number] -> {:put, String.to_integer(number)}
    end
  end

  def apply_one(current, {:put, number}), do: current * 10 + number
  def apply_one(current, {:*, number}), do: current * number
  def apply_one(current, {:/, number}), do: Integer.floor_div(current, number)

  def apply_one(current, {:->, number0, number1}) do
    current
    |> Integer.digits()
    |> Enum.map(fn digit -> if digit == number0, do: number1, else: digit end)
    |> Integer.undigits()
  end

  def apply_one(current, :oct), do: current |> Integer.to_string(8) |> String.to_integer()
  def apply_one(current, :bksp), do: Integer.floor_div(current, 10)

  def one_iteration(current_set, operations) do
    current_set
    |> Enum.flat_map(fn number -> Enum.map(operations, &apply_one(number, &1)) end)
    |> MapSet.new()
  end

  def part_b(lines) do
    operations = parse_input(lines)

    initial = MapSet.new([0])
    iterate_with_limit(initial, initial, operations) |> Enum.sum()
  end

  def iterate_with_limit(current_set, newest, operations) do
    next = one_iteration(newest, operations) |> MapSet.reject(&(&1 >= 10_000))
    new_entries = MapSet.difference(next, current_set)

    if Enum.empty?(new_entries) do
      current_set
    else
      new_current = MapSet.union(current_set, new_entries)
      iterate_with_limit(new_current, new_entries, operations)
    end
  end

  def a() do
    Helpers.file_to_lines!("inputs/day05.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day05.txt")
    |> part_b()
  end
end
