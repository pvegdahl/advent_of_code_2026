defmodule AdventOfCode2026.Day04 do
  alias AdventOfCode2026.Helpers
  alias AdventOfCode2026.Queue

  def part_a(lines) do
    lines
    |> Enum.map(&barcode_cost/1)
    |> Enum.sum()
  end

  def barcode_cost(barcode) do
    barcode_chars = String.graphemes(barcode)

    1..Enum.count(barcode_chars)
    |> Stream.filter(fn pattern_size ->
      pattern_queue = Queue.new() |> Queue.push_many(List.duplicate("?", pattern_size))
      pattern_matches?(barcode_chars, pattern_queue)
    end)
    |> Enum.at(0)
  end

  def pattern_matches?([], _pattern_queue), do: true

  def pattern_matches?([barcode_head | barcode_tail], pattern_queue = %Queue{}) do
    {updated_queue, next} = Queue.pop(pattern_queue)

    cond do
      next == barcode_head -> pattern_matches?(barcode_tail, Queue.push(updated_queue, next))
      barcode_head == "?" -> pattern_matches?(barcode_tail, Queue.push(updated_queue, next))
      next == "?" -> pattern_matches?(barcode_tail, Queue.push(updated_queue, barcode_head))
      true -> false
    end
  end

  def part_b(lines) do
    lines
    |> Enum.join()
    |> barcode_cost()
  end

  def a() do
    Helpers.file_to_lines!("inputs/day04.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day04.txt")
    |> part_b()
  end
end
