defmodule AdventOfCode2026.Day11 do
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    lines
    |> parse_input()
    |> then(fn instructions -> run_all(2026, instructions) end)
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

  def run_all(initial_value, instructions) do
    Enum.reduce(instructions, initial_value, fn instruction, acc -> apply_one(acc, instruction) end)
  end

  def apply_one(acc, {:+, add_num}), do: acc + add_num
  def apply_one(acc, {sub_num, :-}), do: sub_num - acc

  def apply_one(acc, {:+, add_num, comparator, comparator_num}) do
    if compare(acc, comparator, comparator_num) do
      acc + add_num
    else
      acc
    end
  end

  def apply_one(acc, {sub_num, :-, comparator, comparator_num}) do
    if compare(acc, comparator, comparator_num) do
      sub_num - acc
    else
      acc
    end
  end

  defp compare(acc, :<, comparator_num), do: acc < comparator_num
  defp compare(acc, :>, comparator_num), do: acc > comparator_num

  def part_b(lines) do
    lines
    |> parse_input()
    |> then(fn instructions -> run_all_backwards(2026, instructions) end)
    |> Enum.count()
  end

  def run_all_backwards(initial_value, instructions) do
    instructions
    |> Enum.reverse()
    |> Enum.reduce([initial_value], fn instruction, acc -> run_backwards(acc, instruction) end)
  end

  defp run_backwards(candidates, instruction) do
    candidates
    |> Enum.flat_map(&backwards(&1, instruction))
    |> MapSet.new()
  end

  def backwards(acc, {:+, add_num}), do: [acc - add_num]
  def backwards(acc, {sub_num, :-}), do: [sub_num - acc]

  def backwards(acc, {:+, add_num, comparator, comparator_num}) do
    pre_add =
      if compare(acc - add_num, comparator, comparator_num) do
        acc - add_num
      end

    post_add =
      if !compare(acc, comparator, comparator_num) do
        acc
      end

    Enum.reject([pre_add, post_add], &is_nil/1)
  end

  def backwards(acc, {sub_num, :-, comparator, comparator_num}) do
    pre_sub =
      if compare(sub_num - acc, comparator, comparator_num) do
        sub_num - acc
      end

    post_sub =
      if !compare(acc, comparator, comparator_num) do
        acc
      end

    Enum.reject([pre_sub, post_sub], &is_nil/1)
  end

  def apply_to_range({a, b}, {:+, add_num}) do
    [{add(a, add_num), add(b, add_num)}]
  end

  def apply_to_range({a, b}, {sub_num, :-}) do
    [{sub(sub_num, b), sub(sub_num, a)}]
  end

  defp add(:neg_infinity, _add_num), do: :neg_infinity
  defp add(:infinity, _add_num), do: :infinity
  defp add(x, add_num) when is_integer(x), do: x + add_num

  defp sub(_sub_num, :neg_infinity), do: :infinity
  defp sub(_sub_num, :infinity), do: :neg_infinity
  defp sub(sub_num, x) when is_integer(x), do: sub_num - x

  def a() do
    Helpers.file_to_lines!("inputs/day11.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day11.txt")
    |> part_b()
  end
end
