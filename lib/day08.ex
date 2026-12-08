defmodule AdventOfCode2026.Day08 do
  alias AdventOfCode2026.Helpers

  def part_a(_lines) do
    -1
  end

  def parse_input(lines) do
    [seed, start, length] =
      lines
      |> Enum.map(&String.split(&1, ": "))
      |> Enum.map(&Enum.at(&1, 1))
      |> Enum.map(&String.trim/1)

    %{seed: seed, start: String.to_integer(start), length: String.to_integer(length)}
  end

  def part_b(_lines) do
    -1
  end

  def a() do
    Helpers.file_to_lines!("inputs/day08.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day08.txt")
    |> part_b()
  end
end
