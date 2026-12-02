defmodule AdventOfCode2026.Day02 do
  alias AdventOfCode2026.Helpers

  def part_a([line | _]) do
    run_program(String.graphemes(line))
  end

  defp run_program(program) do
    infinite_stream()
    |> Stream.transform(program, &stream_reducer/2)
    |> Enum.count()
  end

  defp infinite_stream(), do: Stream.cycle(color_order())

  defp color_order(), do: ["o", "y", "g", "b", "v", "r"]

  defp stream_reducer(_i, []), do: {:halt, []}
  defp stream_reducer(i, [i | rest]), do: {[i], rest}
  defp stream_reducer(i, acc), do: {[i], acc}

  def part_b([line | _]) do
    line
    |> String.graphemes()
    |> Enum.frequencies()
    |> program_from_frequencies()
    |> run_program()
  end

  defp program_from_frequencies(program_frequencies) do
    color_order()
    |> Enum.reverse()
    |> Enum.flat_map(fn color -> List.duplicate(color, Map.get(program_frequencies, color, 0)) end)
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
