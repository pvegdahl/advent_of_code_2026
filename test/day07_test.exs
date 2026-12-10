defmodule AdventOfCode2026.Day07Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day07

  @tag :skip
  test "Day07 part A example" do
    assert Day07.part_a(example_input()) == {10185, 13797}
  end

  test "parse_input/1" do
    assert Day07.parse_input([
             "A is at 10606,13707",
             "B is +17,-161 from A",
             "C is between A and B",
             "C is between X and B"
           ]) == %{
             "A" => [{:at, {10606, 13707}}, {:line, "C", "B"}],
             "B" => [{:from, "A", {17, -161}}, {:line, "C", "A"}, {:line, "C", "X"}],
             "C" => [{:between, "A", "B"}, {:between, "X", "B"}],
             "X" => [{:line, "C", "B"}]
           }
  end

  defp example_input() do
    """
    A is at 10606,13707
    B is +17,-161 from A
    C is -91,+60 from D
    E is at 10379,13888
    G is +0,-0 from H
    SHOVEL is between F and C
    F is at 9960,13817
    D is between E and B
    """
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.trim/1)
  end

  @tag :skip
  test "Day07 part B example" do
    assert Day07.part_b(example_input()) == 42
  end
end
