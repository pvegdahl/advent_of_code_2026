defmodule AdventOfCode2026.Day01 do
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    frequency_product(lines, :desc)
  end

  defp frequency_product(lines, sort_order) do
    lines
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), sort_order)
    |> Enum.take(3)
    |> Enum.product_by(&elem(&1, 0))
  end

  def part_b(lines) do
    frequency_product(lines, :asc)
  end

  def a() do
    Helpers.file_to_lines!("inputs/day01.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day01.txt")
    |> part_b()
  end
end
