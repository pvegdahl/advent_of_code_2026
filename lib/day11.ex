defmodule AdventOfCode2026.Day11 do
  alias AdventOfCode2026.Helpers

  def part_a(_lines) do
    -1
  end

  def parse_input(lines) do
    lines
    |> Enum.map(&String.split(&1, " "))
    |> Enum.map(&clear_irrelevant_strings/1)
    |> Enum.map(&parse_one/1)
  end

  defp clear_irrelevant_strings(split_string) do
    split_string
    |> Enum.reject(&(&1 == "acc"))
    |> Enum.reject(&(&1 == "="))
  end

  defp parse_one(["+", add_num]), do: {:+, String.to_integer(add_num)}
  defp parse_one([sub_num, "-"]), do: {String.to_integer(sub_num), :-}

  defp parse_one(["+", add_num, "if", comparator, compare_num]) do
    {:+, String.to_integer(add_num), parse_comparator(comparator), String.to_integer(compare_num)}
  end

  defp parse_one([sub_num, "-", "if", comparator, compare_num]) do
    {String.to_integer(sub_num), :-, parse_comparator(comparator), String.to_integer(compare_num)}
  end

  defp parse_comparator(">"), do: :>
  defp parse_comparator("<"), do: :<

  def part_b(_lines) do
    -1
  end

  def a() do
    Helpers.file_to_lines!("inputs/day11.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day11.txt")
    |> part_b()
  end
end
