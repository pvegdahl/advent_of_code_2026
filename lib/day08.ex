defmodule AdventOfCode2026.Day08 do
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    lines
    |> parse_input()
    |> run_it()
  end

  def parse_input(lines) do
    [seed, start, length] =
      lines
      |> Enum.map(&String.split(&1, ": "))
      |> Enum.map(&Enum.at(&1, 1))
      |> Enum.map(&String.trim/1)

    %{seed: seed, start: String.to_integer(start), length: String.to_integer(length)}
  end

  defp run_it(%{seed: seed, start: start, length: length}) do
    {seed, 0}
    |> Stream.iterate(fn {string, i} -> {one_iteration(string, i), i + 1} end)
    |> Stream.drop_while(fn {string, _i} -> String.length(string) < start + length end)
    |> Enum.at(0)
    |> elem(0)
    |> then(fn string -> String.slice(string, start - 1, length) end)
  end

  def one_iteration(string, i) do
    to_append = String.slice(string, i, i + 1) |> String.reverse()
    string <> to_append
  end

  def part_b(lines) do
    lines
    |> parse_input()
    |> Map.update!(:start, fn start -> start + 100_000_000_000_000 end)
    |> run_it()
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
