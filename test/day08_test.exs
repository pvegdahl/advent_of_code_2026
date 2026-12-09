defmodule AdventOfCode2026.Day08Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day08

  test "Day08 part A example" do
    assert Day08.part_a(example_input()) == "dceacbed"
  end

  test "parse_input" do
    assert Day08.parse_input(example_input()) == %{seed: "abcde", start: 59, length: 8}
  end

  describe "one_iteration/2" do
    for {string, i, expected} <- [
          {"abcde", 0, "abcdea"},
          {"abcdea", 1, "abcdeacb"},
          {"abcdeacb", 2, "abcdeacbedc"}
        ] do
      @string string
      @i i
      @expected expected

      test "\"#{@string}\", #{@i} -> \"#{@expected}\"" do
        assert Day08.one_iteration(@string, @i) == @expected
      end
    end
  end

  defp example_input() do
    """
    Seed: abcde
    Password start: 60
    Password length: 8
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  test "Day08 part B example" do
    assert Day08.part_b(example_input()) == "edebcaac"
  end

  #  test "explore" do
  #    {"abcde", 0}
  #    |> Stream.iterate(fn {string, i} -> {Day08.one_iteration(string, i), i + 1} end)
  #    |> Stream.map(fn {string, _i} -> String.slice(string, -8..-1) end)
  #    |> Stream.with_index()
  #    |> Stream.take(1000)
  #    |> Enum.group_by(&elem(&1, 0), &elem(&1, 1))
  #    |> Enum.reject(fn {_key, values} -> Enum.count(values) < 4 end)
  #    |> intervals()
  #    |> Enum.filter(&Map.has_key?(&1, :interval))
  #    |> IO.inspect()
  #  end
  #
  #  defp intervals(groups) do
  #    groups
  #    |> Enum.map(fn {key, values} ->
  #       values
  #       |> determine_interval()
  #       |> Map.put(:key, key)
  #    end)
  #  end
  #
  #  # This approach only works if the numbers line up exactly. That doesn't rule it out. AoC sometimes gives inputs with
  #  # very specific properties.
  #  test "determine_interval/1" do
  #    assert  determine_interval([1, 2, 4, 7, 11, 16]) == %{start: 1, step: 1, interval: 1}
  #    assert  determine_interval([10, 12, 17, 25, 36]) == %{start: 10, step: 3, interval: 2}
  #  end
  #
  #  defp determine_interval([a, b, c | _tail] = list) do
  #    first = b - a
  #    second = c - b
  #    step = second - first
  #
  #    if check(list, first, step) do
  #      %{start: a, interval: first, step: step}
  #    else
  #      %{}
  #    end
  #  end
  #
  #  defp check([_], _interval, _step), do: true
  #  defp check([a, b | tail], interval, step) do
  #    if b - a == interval do
  #      check([b | tail], interval + step, step)
  #    else
  #      false
  #    end
  #  end

  # More promising:
  # We can calculate exactly how many iterations will get to the minimum string size. Then we know exactly which part
  # of the string will eventually be copied, so we don't need to copy all of the way out. It could possibly span two
  # copies, but that adds only minimal complexity. The trickier part is that the string grows O(N^2), so we'll need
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
  # X = (-b +/- sqrt(b^2 - 4*a*c)) / (2*a)
  #
  # C is very negative, to one solution will be very positive, and the other very negative. Take the ceil of the
  # positive one.
end
