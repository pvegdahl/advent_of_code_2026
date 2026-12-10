defmodule AdventOfCode2026.Day09Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day09

  test "Day09 part A example" do
    assert Day09.part_a(example_input()) == 290_521
  end

  test "parse_grid/1" do
    assert Day09.parse_grid(small_example_grid()) ==
             %{
               {0, 0} => "F",
               {0, 1} => "|",
               {0, 2} => "L",
               {1, 0} => "-",
               {1, 1} => "#",
               {1, 2} => "-",
               {2, 0} => "7",
               {2, 1} => "|",
               {2, 2} => "J"
             }
  end

  test "score_grid/1" do
    assert small_example_grid() |> Day09.parse_grid() |> Day09.score_grid() == 50104
  end

  describe "infer_trace" do
    defp example_grid(), do: example_input() |> Day09.parse_grid()

    test "nw corner" do
      assert Day09.infer_trace(example_grid(), {0, 0}) == "F"
    end
  end

  defp example_input() do
    """
    ...#..
    ......
    F...F.
    L..7..
    ......
    ...#..
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  defp small_example_grid() do
    """
    F-7
    |#|
    L-J
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day09 part B example" do
    assert Day09.part_b(example_input()) == 42
  end
end
