defmodule AdventOfCode2026.Day05Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day05

  test "Day05 part A example" do
    assert Day05.part_a(example_input()) == 4268
  end

  test "parse_input/1" do
    assert Day05.parse_input(example_input()) == [{:put, 9}, {:*, 9}, {:/, 2}, {:->, 1, 9}, :oct, :bksp]
  end

  describe "apply_one/2" do
    test "put" do
      assert Day05.apply_one(0, {:put, 3}) == 3
      assert Day05.apply_one(78, {:put, 9}) == 789
      assert Day05.apply_one(0, {:put, 0}) == 0
    end

    test "*" do
      assert Day05.apply_one(0, {:*, 7}) == 0
      assert Day05.apply_one(27, {:*, 3}) == 81
      assert Day05.apply_one(123, {:*, 2}) == 246
    end

    test "/" do
      assert Day05.apply_one(0, {:/, 7}) == 0
      assert Day05.apply_one(27, {:/, 3}) == 9
      assert Day05.apply_one(123, {:/, 2}) == 61
    end

    test "->" do
      assert Day05.apply_one(0, {:->, 1, 7}) == 0
      assert Day05.apply_one(0, {:->, 0, 7}) == 7
      assert Day05.apply_one(10101, {:->, 0, 7}) == 17171
      assert Day05.apply_one(123, {:->, 1, 0}) == 23
    end

    test ":oct" do
      assert Day05.apply_one(0, :oct) == 0
      assert Day05.apply_one(8, :oct) == 10
      assert Day05.apply_one(173, :oct) == 255
    end

    test ":bksp" do
      assert Day05.apply_one(0, :bksp) == 0
      assert Day05.apply_one(8, :bksp) == 0
      assert Day05.apply_one(173, :bksp) == 17
    end
  end

  defp example_input() do
    """
    [9] [*9] [/2] [1->9] [oct] [bksp]
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day05 part B example" do
    assert Day05.part_b(example_input()) == 42
  end
end
