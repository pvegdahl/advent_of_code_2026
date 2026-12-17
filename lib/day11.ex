defmodule AdventOfCode2026.Day11 do
  alias AdventOfCode2026.Helpers
  alias AdventOfCode2026.InfinityMath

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

  def apply_one(acc, {:+, add_num}), do: InfinityMath.add(acc, add_num)
  def apply_one(acc, {sub_num, :-}), do: InfinityMath.subtract(sub_num, acc)

  def apply_one(acc, {:+, add_num, comparator, comparator_num}) do
    if compare(acc, comparator, comparator_num) do
      InfinityMath.add(acc, add_num)
    else
      acc
    end
  end

  def apply_one(acc, {sub_num, :-, comparator, comparator_num}) do
    if compare(acc, comparator, comparator_num) do
      InfinityMath.subtract(sub_num, acc)
    else
      acc
    end
  end

  defp compare(acc, :<, comparator_num), do: InfinityMath.compare(acc, comparator_num) == :lt
  defp compare(acc, :>, comparator_num), do: InfinityMath.compare(acc, comparator_num) == :gt

  def part_b(lines) do
    lines
    |> parse_input()
    |> Enum.reduce([{{:neg_infinity, :infinity}, 1}], fn instruction, acc ->
      apply_to_counted_ranges(acc, instruction)
    end)
    |> Enum.find(fn {{a, b}, _count} ->
      InfinityMath.compare(a, 2026) != :gt and InfinityMath.compare(b, 2026) != :lt
    end)
    |> elem(1)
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

  def apply_to_counted_ranges(ranges, instruction) do
    ranges
    |> Enum.flat_map(fn {range, count} -> range |> apply_to_range(instruction) |> Enum.map(&{&1, count}) end)
    |> Enum.sort(&sort_counted_ranges/2)
    |> merge_counted_ranges()
  end

  def apply_to_range(range, instruction) do
    range
    |> split_range(instruction)
    |> Enum.map(fn {a, b} ->
      [apply_one(a, instruction), apply_one(b, instruction)]
      |> Enum.sort(&InfinityMath.sorter/2)
      |> List.to_tuple()
    end)
  end

  def split_range(range, {_, _}), do: [range]

  def split_range({a, b} = range, {_, _, comparator, comparator_num}) do
    a_compare = InfinityMath.compare(a, comparator_num)
    b_compare = InfinityMath.compare(b, comparator_num)

    case {a_compare, b_compare, comparator} do
      {:lt, :lt, _} -> [range]
      {:gt, :gt, _} -> [range]
      {_, :gt, :>} -> [{a, comparator_num}, {comparator_num + 1, b}]
      {:lt, _, :<} -> [{a, comparator_num - 1}, {comparator_num, b}]
      _ -> [range]
    end
  end

  defp sort_counted_ranges({{a0, b0}, count0}, {{a1, b1}, count1}) do
    cond do
      a0 < a1 -> true
      a0 == a1 && b0 < b1 -> true
      a0 == a1 && b0 == b1 -> count0 <= count1
      true -> false
    end
  end

  def merge_counted_ranges([counted_range]), do: [counted_range]

  def merge_counted_ranges([{{_a0, b0}, _count0} = cr0, {{a1, _b1}, _count1} = cr1 | rest]) do
    dbg()

    case InfinityMath.compare(b0, a1) do
      :lt -> [cr0 | merge_counted_ranges([cr1 | rest])]
      _ -> merge_counted_ranges(merge_two_ranges(cr0, cr1) ++ rest)
    end
    |> IO.inspect()
  end

  defp merge_two_ranges({range, count0}, {range, count1}), do: [{range, count0 + count1}]

  defp merge_two_ranges({{a, b0}, count0}, {{a, b1}, count1}),
    do: [{{a, b0}, count0 + count1}, {{InfinityMath.add(b0, 1), b1}, count1}]

  defp merge_two_ranges({{a0, b}, count0}, {{a1, b}, count1}),
    do: [{{a0, InfinityMath.subtract(a1, 1)}, count0}, {{a1, b}, count0 + count1}]

  defp merge_two_ranges({{a0, b0}, count0}, {{a1, b1}, count1}) do
    # Case 0: b0 < b1
    # Case 1 b1 < b0 (1 inside of 0)
    if b0 < b1 do
      [
        {{a0, InfinityMath.subtract(a1, 1)}, count0},
        {{a1, b0}, count0 + count1},
        {{InfinityMath.add(b0, 1), b1}, count1}
      ]
    else
      [
        {{a0, InfinityMath.subtract(a1, 1)}, count0},
        {{a1, b1}, count0 + count1},
        {{InfinityMath.add(b1, 1), b0}, count0}
      ]
    end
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
