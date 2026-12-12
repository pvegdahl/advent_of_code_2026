defmodule AdventOfCode2026.Day10Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day10

  test "Day10 part A example" do
    assert Day10.part_a(example_input()) == 48384
  end

  test "parse_lines/1" do
    lines =
      """
      ######
      #@#..#
      #..#.#
      #...S#
      ######

      #########
      #@..#@..#
      ###.#.#.#
      #..S#..S#
      #########
      """
      |> String.trim()
      |> String.split("\n")
      |> Enum.map(&String.trim/1)

    assert Day10.parse_lines(lines) ==
             [
               {
                 MapSet.new([{1, 1}]),
                 %{
                   {1, 1} => "@",
                   {3, 1} => ".",
                   {4, 1} => ".",
                   {1, 2} => ".",
                   {2, 2} => ".",
                   {4, 2} => ".",
                   {1, 3} => ".",
                   {2, 3} => ".",
                   {3, 3} => ".",
                   {4, 3} => "S"
                 }
               },
               {
                 MapSet.new([{1, 1}, {5, 1}]),
                 %{
                   {1, 1} => "@",
                   {2, 1} => ".",
                   {3, 1} => ".",
                   {5, 1} => "@",
                   {6, 1} => ".",
                   {7, 1} => ".",
                   {3, 2} => ".",
                   {5, 2} => ".",
                   {7, 2} => ".",
                   {1, 3} => ".",
                   {2, 3} => ".",
                   {3, 3} => "S",
                   {5, 3} => ".",
                   {6, 3} => ".",
                   {7, 3} => "S"
                 }
               }
             ]
  end

  defp example_input() do
    """
    ###################
    #@#...#@....#@....#
    #.#.#.#.###.#.#####
    #...#.#.#.#.#.#...#
    #.#####.#.#.#.#.#.#
    #....S#...#S#...#S#
    ###################

    #########################
    #@..#.#@....#@..#.#@....#
    #.###.#.#####.#.#.#####.#
    #.....#.#...#.#.#.#.#...#
    #####.#.#.###.###.#.#.###
    #....S#....S#....S#....S#
    #########################

    #########################
    #@..#...#@....#.#@......#
    #.#.#.#.#.#####.#.#.#####
    #.#...#.#.#.....#.#.....#
    #.#######.#.###.#.#####.#
    #...#...#.#...#.#.#...#.#
    #.#.#.###.###.#.#.###.#.#
    #.#....S#.....#S#...#..S#
    #########################
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  describe "grid_cost/1" do
    setup do
      [one, two, three] = example_input() |> Day10.parse_lines()
      %{one: one, two: two, three: three}
    end

    test("first example grid", %{one: one}, do: assert(Day10.grid_cost(one) == 28))
    test("second example grid", %{two: two}, do: assert(Day10.grid_cost(two) == 36))
    test("third example grid", %{three: three}, do: assert(Day10.grid_cost(three) == 48))
  end

  test "Day10 part B example" do
    assert Day10.part_b(example_input()) == 21 * 16 * 34
  end

  describe "grid_cost_b/1" do
    setup do
      [one, two, three] = example_input() |> Day10.parse_lines()
      %{one: one, two: two, three: three}
    end

    test("first example grid", %{one: one}, do: assert(Day10.grid_cost_b(one) == 21))
    test("second example grid", %{two: two}, do: assert(Day10.grid_cost_b(two) == 16))
    test("third example grid", %{three: three}, do: assert(Day10.grid_cost_b(three) == 34))
  end
end
