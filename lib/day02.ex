defmodule AdventOfCode2026.Day02 do
  alias AdventOfCode2026.Helpers

  def part_a([line | _]) do
    infinite_stream()
    |> Stream.transform(String.graphemes(line), &stream_reducer/2)
    |> Enum.count()
  end

  defp infinite_stream(), do: Stream.cycle(["o", "y", "g", "b", "v", "r"])

  defp stream_reducer(_i, []), do: {:halt, []}
  defp stream_reducer(i, [i | rest]), do: {[i], rest}
  defp stream_reducer(i, acc), do: {[i], acc}

  def part_b(_lines) do
    -1
  end

  def a() do
    Helpers.file_to_lines!("inputs/day02.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day02.txt")
    |> part_b()
  end
end
