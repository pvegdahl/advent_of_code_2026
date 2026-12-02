defmodule AdventOfCode2026.Day02Test do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.Day02

  test "Day02 part A example" do
    assert Day02.part_a(["obbvb"]) == 16
    assert Day02.part_a(["roygbv"]) == 11
    assert Day02.part_a(["vbgyor"]) == 30
    assert Day02.part_a(["vvvvvv"]) == 35
  end

  test "Day02 part B example" do
    assert Day02.part_b(["rybryb"]) == 32
    assert Day02.part_b(["vrvbvg"]) == 33
    assert Day02.part_b(["groovyyoyo"]) == 55
    assert Day02.part_b(["roygbvroygbvroygbv"]) == 103
  end
end
