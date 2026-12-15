defmodule AdventOfCode2026.Day11 do
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    lines
    |> parse_input()
    |> Enum.reduce(2026, fn instruction, acc -> apply_one(acc, instruction) end)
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

  defp apply_one(acc, {:+, add_num}), do: acc + add_num
  defp apply_one(acc, {sub_num, :-}), do: sub_num - acc

  defp apply_one(acc, {:+, add_num, comparator, comparator_num}) do
    if compare(acc, comparator, comparator_num) do
      acc + add_num
    else
      acc
    end
  end

  defp apply_one(acc, {sub_num, :-, comparator, comparator_num}) do
    if compare(acc, comparator, comparator_num) do
      sub_num - acc
    else
      acc
    end
  end

  defp compare(acc, :<, comparator_num), do: acc < comparator_num
  defp compare(acc, :>, comparator_num), do: acc > comparator_num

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
