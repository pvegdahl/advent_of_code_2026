defmodule AdventOfCode2026.HelpersTest do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Helpers

  test "A reversed map of lists with one key and one value" do
    assert Helpers.reverse_map_of_lists(%{1 => [2]}) == %{2 => [1]}
  end

  test "A reversed map of lists with two keys, each with one distinct value" do
    assert Helpers.reverse_map_of_lists(%{1 => [2], 3 => [4]}) == %{2 => [1], 4 => [3]}
  end

  test "A complex test of reversed map of lists" do
    assert Helpers.reverse_map_of_lists(%{1 => [2, 3, 4], 0 => [4, 5, 6]}) == %{
             2 => [1],
             3 => [1],
             # Note: This ordering is only guaranteed by the current Erlang implementation of small maps.
             4 => [0, 1],
             5 => [0],
             6 => [0]
           }
  end

  describe "stream_until_stable/1" do
    test "1..10, 10" do
      inputs = (1..10 |> Enum.to_list()) ++ [10]
      assert Helpers.stream_until_stable(inputs) == 10
    end

    test "a long cycling stream, but it ends eventually" do
      long_stream =
        Stream.cycle([:alpha, :beta, :gamma])
        |> Stream.take(1000)

      the_end = Stream.cycle([:omega])
      inputs = Stream.concat(long_stream, the_end)

      assert Helpers.stream_until_stable(inputs) == :omega
    end
  end

  describe "breadth_first_search" do
    test "start at goal" do
      start = 0
      get_candidates = fn n -> [n + 1, n - 1] end
      goal? = fn n -> n == 0 end
      assert Helpers.breadth_first_search(start, get_candidates, goal?) == {:ok, [0]}
    end

    test "search a number line" do
      start = 0
      get_candidates = fn n -> [n + 1, n - 1] end
      goal? = fn n -> n == 10 end
      assert Helpers.breadth_first_search(start, get_candidates, goal?) == {:ok, Enum.to_list(0..10)}
    end

    test "terminate an impossible search" do
      start = 0
      points = -9..9
      get_candidates = fn n -> [n + 1, n - 1] |> Enum.filter(&(&1 in points)) end
      goal? = fn n -> n == 10 end
      assert Helpers.breadth_first_search(start, get_candidates, goal?) == :error
    end
  end
end
