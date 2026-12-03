defmodule AdventOfCode2026.Day03Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day03

  test "Day03 part A example 1" do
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

  test "Day03 part A example 2" do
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

  test "Day03 part A example 3" do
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

  test "Day03 part A example 4" do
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

  test "Day03 part A example 5" do
    assert """
           #..#
           .##.
           .##.
           #..#
           """
           |> parse_lines()
           |> Day03.part_a() == 2
  end

  test "Day03 part A example 6" do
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

  test "Day03 part A example 7" do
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

  test "Day03 part A example 8" do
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

  test "Day03 part A example 9" do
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

  test "Day03 part A example 10" do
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

  defp parse_lines(text), do: text |> String.split("\n") |> Enum.map(&String.trim/1) |> Enum.reject(&(&1 == ""))

  defp example_input() do
    """
    TODO
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day03 part B example" do
    assert Day03.part_b(example_input()) == 42
  end
end
