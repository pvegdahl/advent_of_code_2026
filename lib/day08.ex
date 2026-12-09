defmodule AdventOfCode2026.Day08 do
  alias AdventOfCode2026.Helpers

  def part_a(lines) do
    lines
    |> parse_input()
    |> clever_way()
  end

  def parse_input(lines) do
    [seed, start, length] =
      lines
      |> Enum.map(&String.split(&1, ": "))
      |> Enum.map(&Enum.at(&1, 1))
      |> Enum.map(&String.trim/1)

    # start-1 for zero indexing
    %{seed: seed, start: String.to_integer(start) - 1, length: String.to_integer(length)}
  end

  defp run_it(%{seed: seed, start: start, length: length}) do
    {seed, 0}
    |> Stream.iterate(fn {string, i} -> {one_iteration(string, i), i + 1} end)
    |> Stream.drop_while(fn {string, _i} -> String.length(string) < start + length end)
    |> Enum.at(0)
    |> elem(0)
    |> then(fn string -> String.slice(string, start, length) end)
  end

  def one_iteration(string, i) do
    to_append = String.slice(string, i, i + 1) |> String.reverse()
    string <> to_append
  end

  def part_b(lines) do
    lines
    |> parse_input()
    |> Map.update!(:start, fn start -> start + 100_000_000_000_000 end)
    |> clever_way()
  end

  # We can calculate exactly how many iterations will get to the minimum string size. Then we know exactly which part
  # of the string will eventually be copied, so we don't need to copy all of the way out. It could possibly span two
  # copies, which adds some minimal complexity. The trickier part is that the string grows O(N^2), so we'll need
  # about 1e7 iterations to get to 1e14... which means we need to iterate to a length of ~1e7. Some options:
  #   1) Maybe the current approach is fast enough to get that large.
  #   2) A more efficient data structure with structural sharing.
  #   3) Once we calculate the spot we need, then we have the same problem, and can shrink it another sqrt... and again.
  #
  # (1) will be the fastest to implement if it works in a reasonable time frame. (3) is the most elegant and fastest to
  # run. However, I need to solve the math regardless, so (3) is similar work anyway.
  #
  # Size after N iterations: starting_size + 1 + 2 + 3 + ... + N => starting_size + N*(N+1) / 2
  # To get to target_size: N^2 + N + 2*(starting_size - target_size) = 0
  # A = 1, B = 1, C = 2*(starting_size - target_size)
  #
  # N = (-b +/- sqrt(b^2 - 4*a*c)) / (2*a)
  # N = (-1 +/- sqrt(1 - 4*c)) / 2
  # N = (-1 + sqrt(1 - 4*c)) / 2
  #
  # C is very negative, to one solution will be very positive, and the other very negative. Take the ceil of the
  # positive one.
  defp clever_way(%{seed: _, start: start, length: _} = state) when start < 50 do
    run_it(state)
  end

  defp clever_way(%{seed: seed, start: start, length: length}) do
    target_size = start + length
    seed_size = String.length(seed)

    {iterations, final_size} = iterations_to_size(seed_size, target_size)
    extras = final_size - target_size

    # Does the string span two iterations? This is AOC, of course it does!
    if extras + length > iterations do
      length1 = iterations - extras
      length0 = length - length1

      new_start0 = iterations - 2
      new_start1 = iterations + extras - 1

      part0 =
        clever_way(%{seed: seed, start: new_start0, length: length0})
        |> String.reverse()

      part1 =
        clever_way(%{seed: seed, start: new_start1, length: length1})
        |> String.reverse()

      part0 <> part1
    else
      new_start = iterations + extras - 1

      clever_way(%{seed: seed, start: new_start, length: length})
      |> String.reverse()
    end
  end

  defp iterations_to_size(seed_size, target_size) do
    iterations = ((-1 + :math.sqrt(1 - 4 * 2 * (seed_size - target_size))) / 2) |> Float.ceil() |> trunc()
    {iterations, size_at_iteration(seed_size, iterations)}
  end

  defp size_at_iteration(seed_size, iterations), do: seed_size + div(iterations * (iterations + 1), 2)

  def a() do
    Helpers.file_to_lines!("inputs/day08.txt")
    |> part_a()
  end

  def b() do
    Helpers.file_to_lines!("inputs/day08.txt")
    |> part_b()
  end
end
