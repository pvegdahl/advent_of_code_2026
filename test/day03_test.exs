defmodule AdventOfCode2026.Day03Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day03

  describe "Day03 part A" do
    test "example 1" do
      assert """
             #...#
             .....
             .....
             .....
             #...#
             """
             |> parse_lines()
             |> Day03.part_a() == 1
    end

    test "example 2" do
      assert """
             .#..#
             .....
             .....
             .#..#
             .....
             """
             |> parse_lines()
             |> Day03.part_a() == 1
    end

    test "example 3" do
      assert """
             .....
             .....
             .##..
             .##..
             .....
             """
             |> parse_lines()
             |> Day03.part_a() == 1
    end

    test "example 4" do
      assert """
             #.###
             .##.#
             ##.##
             .#.#.
             .##.#
             """
             |> parse_lines()
             |> Day03.part_a() == 1
    end

    test "example 5" do
      assert """
             #..#
             .##.
             .##.
             #..#
             """
             |> parse_lines()
             |> Day03.part_a() == 2
    end

    test "example 6" do
      assert """
             #...#
             .....
             ..#.#
             .....
             #.#.#
             """
             |> parse_lines()
             |> Day03.part_a() == 2
    end

    test "example 7" do
      assert """
             #...#..
             .......
             ..#...#
             .......
             #...#..
             .......
             ..#...#
             """
             |> parse_lines()
             |> Day03.part_a() == 2
    end

    test "example 8" do
      assert """
             .##..
             .##.#
             .....
             #.##.
             ..##.
             """
             |> parse_lines()
             |> Day03.part_a() == 2
    end

    test "example 9" do
      assert """
             #.#.#
             .....
             #.#.#
             .....
             #.#.#
             """
             |> parse_lines()
             |> Day03.part_a() == 5
    end

    test "example 10" do
      assert """
             #####
             #####
             #####
             #####
             #####
             """
             |> parse_lines()
             |> Day03.part_a() == 30
    end
  end

  defp parse_lines(text), do: text |> String.split("\n") |> Enum.map(&String.trim/1) |> Enum.reject(&(&1 == ""))

  defp example_input() do
    """
    TODO
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  describe "Day03 part B" do
    test "example 1" do
      assert """
             #...#
             .....
             .....
             .....
             #...#
             """
             |> parse_lines()
             |> Day03.part_b() == 1
    end

    test "example 2" do
      assert """
             .#...
             ....#
             .....
             #....
             ...#.
             """
             |> parse_lines()
             |> Day03.part_b() == 1
    end

    test "example 3" do
      assert """
             ..#..
             .....
             #...#
             .....
             ..#..
             """
             |> parse_lines()
             |> Day03.part_b() == 1
    end

    test "example 4" do
      assert """
             ....#..
             .......
             #......
             .......
             ......#
             .......
             ..#....
             """
             |> parse_lines()
             |> Day03.part_b() == 1
    end

    test "example 5" do
      assert """
             #..#..#
             .......
             .......
             #..#..#
             .......
             .......
             #..#..#
             """
             |> parse_lines()
             |> Day03.part_b() == 6
    end

    test "example 6" do
      assert """
             ..#....
             ....#..
             .#....#
             ...#...
             #....#.
             ..#....
             ....#..
             """
             |> parse_lines()
             |> Day03.part_b() == 6
    end

    test "example 7" do
      assert """
             #.###
             .##.#
             ##.##
             .#.#.
             .##.#
             """
             |> parse_lines()
             |> Day03.part_b() == 5
    end

    test "example 8" do
      assert """
             #######
             #######
             #######
             #######
             #######
             #######
             #######
             """
             |> parse_lines()
             |> Day03.part_b() == 196
    end
  end
end
