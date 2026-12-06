defmodule AdventOfCode2026.Day06Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day06

  test "Day06 part A example" do
    assert Day06.part_a(example_input()) == 6
  end

  test "build_relationships/1" do
    assert Day06.build_relationships(example_input()) == %{
             1 => MapSet.new([3, 4, 6]),
             2 => MapSet.new([5, 9]),
             3 => MapSet.new([1, 8]),
             4 => MapSet.new([1, 9]),
             5 => MapSet.new([2, 6, 7]),
             6 => MapSet.new([1, 5, 8, 9]),
             7 => MapSet.new([5, 8]),
             8 => MapSet.new([3, 6, 7]),
             9 => MapSet.new([2, 4, 6])
           }
  end

  test "group_by_neighbors/1" do
    relationships = Day06.build_relationships(example_input())

    assert Day06.group_by_neighbors(relationships) == %{
             2 => MapSet.new([2, 3, 4, 7]),
             3 => MapSet.new([1, 5, 8, 9]),
             4 => MapSet.new([6])
           }
  end

  defp example_input() do
    """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  test "Day06 part B example" do
    assert Day06.part_b(example_input(), %{1 => {11, 20}, 2 => {10, 22}, 3 => {12, 20}}, 7) == {12, 22}
  end

  test "build_grid/1" do
    assert example_input() |> Day06.build_relationships() |> Day06.build_grid() == %{
             {0, 0} => 2,
             {1, 0} => 5,
             {2, 0} => 7,
             {0, 1} => 9,
             {1, 1} => 6,
             {2, 1} => 8,
             {0, 2} => 4,
             {1, 2} => 1,
             {2, 2} => 3
           }
  end
end
