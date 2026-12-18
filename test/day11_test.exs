defmodule AdventOfCode2026.Day11Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day11

  test "Day11 part A example" do
    assert Day11.part_a(example_input()) == 3545
  end

  test "parse_input/1" do
    assert Day11.parse_input(example_input() |> Enum.take(4)) == [
             {:+, 48, :<, 460},
             {1538, :-},
             {2109, :-, :>, 1055},
             {:+, 513}
           ]
  end

  defp example_input() do
    """
    acc = acc + 48 if acc < 460
    acc = 1538 - acc
    acc = 2109 - acc if acc > 1055
    acc = acc + 513
    acc = acc + -8 if acc > 1554
    acc = 3937 - acc
    acc = 4773 - acc if acc > 2385
    acc = acc + 1 if acc > 2380
    acc = 4765 - acc if acc < 2382
    acc = acc + -1 if acc < 2384
    acc = 4769 - acc if acc < 2385
    acc = acc + -359
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  test "Day11 part B example" do
    assert Day11.part_b(example_input()) == 40
  end

  describe "apply_to_counted_ranges/2" do
    test "getting tricky" do
      counted_ranges = [{{0, 10}, 2}, {{11, 15}, 1}]
      instruction = {12, :-, :>, 10}
      assert Day11.apply_to_counted_ranges(counted_ranges, instruction) == [{{-3, -1}, 1}, {{0, 1}, 3}, {{2, 10}, 2}]
    end
  end

  describe "apply_to_range/2" do
    for {range, expected} <- [
          {{:neg_infinity, :infinity}, [{:neg_infinity, :infinity}]},
          {{7, :infinity}, [{12, :infinity}]},
          {{:neg_infinity, -3}, [{:neg_infinity, 2}]},
          {{13, 21}, [{18, 26}]}
        ] do
      @range range
      @expected expected

      test "#{inspect(range)} on a simple add}" do
        instruction = {:+, 5}
        assert Day11.apply_to_range(@range, instruction) == @expected
      end
    end

    for {range, expected} <- [
          {{:neg_infinity, :infinity}, [{:neg_infinity, :infinity}]},
          {{7, :infinity}, [{:neg_infinity, 5}]},
          {{:neg_infinity, -3}, [{15, :infinity}]},
          {{13, 21}, [{-9, -1}]}
        ] do
      @range range
      @expected expected

      test "#{inspect(range)} on a simple subtract}" do
        instruction = {12, :-}
        assert Day11.apply_to_range(@range, instruction) == @expected
      end
    end

    for {range, expected} <- [
          {{:neg_infinity, :infinity}, [{:neg_infinity, 11}, {2, :infinity}]},
          {{0, :infinity}, [{10, 11}, {2, :infinity}]},
          {{2, 7}, [{2, 7}]},
          {{7, :infinity}, [{7, :infinity}]},
          {{:neg_infinity, -3}, [{:neg_infinity, 7}]},
          {{13, 21}, [{13, 21}]}
        ] do
      @range range
      @expected expected

      test "#{inspect(range)} on a conditional < add}" do
        instruction = {:+, 10, :<, 2}
        assert Day11.apply_to_range(@range, instruction) == @expected
      end
    end

    for {range, expected} <- [
          {{:neg_infinity, :infinity}, [{:neg_infinity, 2}, {:neg_infinity, 7}]},
          {{0, :infinity}, [{0, 2}, {:neg_infinity, 7}]},
          {{2, 7}, [{2, 2}, {3, 7}]},
          {{7, :infinity}, [{:neg_infinity, 3}]},
          {{:neg_infinity, -3}, [{:neg_infinity, -3}]},
          {{13, 21}, [{-11, -3}]}
        ] do
      @range range
      @expected expected

      test "#{inspect(range)} on a conditional > subtract}" do
        instruction = {10, :-, :>, 2}
        assert Day11.apply_to_range(@range, instruction) == @expected
      end
    end
  end

  describe "split_range/2" do
    test "no split when the instruction doesn't split" do
      assert Day11.split_range({:neg_infinity, :infinity}, {:+, 20}) == [{:neg_infinity, :infinity}]
      assert Day11.split_range({:neg_infinity, :infinity}, {32, :-}) == [{:neg_infinity, :infinity}]
    end

    for {range, expected} <- [
          {{:neg_infinity, :infinity}, [{:neg_infinity, 1}, {2, :infinity}]},
          {{0, :infinity}, [{0, 1}, {2, :infinity}]},
          {{2, 7}, [{2, 7}]},
          {{1, 7}, [{1, 1}, {2, 7}]},
          {{-10, 1}, [{-10, 1}]},
          {{-10, 2}, [{-10, 1}, {2, 2}]}
        ] do
      @range range
      @expected expected

      test "#{inspect(range)} on a conditional <}" do
        instruction = {:+, 10, :<, 2}
        assert Day11.split_range(@range, instruction) == @expected
      end
    end

    for {range, expected} <- [
          {{:neg_infinity, :infinity}, [{:neg_infinity, 2}, {3, :infinity}]},
          {{0, :infinity}, [{0, 2}, {3, :infinity}]},
          {{2, 7}, [{2, 2}, {3, 7}]},
          {{1, 7}, [{1, 2}, {3, 7}]},
          {{3, 7}, [{3, 7}]},
          {{-10, 1}, [{-10, 1}]},
          {{-10, 3}, [{-10, 2}, {3, 3}]}
        ] do
      @range range
      @expected expected

      test "#{inspect(range)} on a conditional >}" do
        instruction = {10, :-, :>, 2}
        assert Day11.split_range(@range, instruction) == @expected
      end
    end
  end

  test "merge_counted_ranges/1" do
    range0 = {{1, 10}, 1}
    range1 = {{3, 5}, 2}
    range2 = {{4, 7}, 3}
    range3 = {{9, 12}, 4}

    assert Day11.merge_counted_ranges([range0, range1, range2, range3]) == [
             {{1, 2}, 1},
             {{3, 3}, 3},
             {{4, 5}, 6},
             {{6, 7}, 4},
             {{8, 8}, 1},
             {{9, 10}, 5},
             {{11, 12}, 4}
           ]
  end

  describe "merge_two_ranges/1" do
    test "disjoint ranges" do
      range0 = {{1, 5}, 2}
      range1 = {{7, 10}, 1}
      assert Day11.merge_two_ranges(range0, range1) == [range0, range1]
    end

    test "same range" do
      range0 = {{86, 99}, 2}
      range1 = {{86, 99}, 7}
      assert Day11.merge_two_ranges(range0, range1) == [{{86, 99}, 9}]
    end

    test "shared start" do
      range0 = {{1, 5}, 2}
      range1 = {{1, 10}, 1}
      assert Day11.merge_two_ranges(range0, range1) == [{{1, 5}, 3}, {{6, 10}, 1}]
    end

    test "shared end" do
      range0 = {{1, 10}, 2}
      range1 = {{7, 10}, 1}
      assert Day11.merge_two_ranges(range0, range1) == [{{1, 6}, 2}, {{7, 10}, 3}]
    end

    test "in the middle" do
      range0 = {{1, 10}, 2}
      range1 = {{3, 7}, 3}
      assert Day11.merge_two_ranges(range0, range1) == [{{1, 2}, 2}, {{3, 7}, 5}, {{8, 10}, 2}]
    end

    test "overlap in the middle" do
      range0 = {{1, 7}, 35}
      range1 = {{3, 10}, 12}
      assert Day11.merge_two_ranges(range0, range1) == [{{1, 2}, 35}, {{3, 7}, 47}, {{8, 10}, 12}]
    end
  end
end
