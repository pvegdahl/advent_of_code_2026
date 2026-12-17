defmodule AdventOfCode2026.InfinityMathTest do
  use ExUnit.Case, async: true

  alias AdventOfCode2026.InfinityMath

  describe "add/2" do
    test "infinity plus anything is infinity" do
      assert InfinityMath.add(:infinity, Enum.random(-1000..1000)) == :infinity
      assert InfinityMath.add(Enum.random(-1000..1000), :infinity) == :infinity
      assert InfinityMath.add(:infinity, :infinity) == :infinity
    end

    test "negative infinity plus anything is negative infinity" do
      assert InfinityMath.add(:neg_infinity, Enum.random(-1000..1000)) == :neg_infinity
      assert InfinityMath.add(Enum.random(-1000..1000), :neg_infinity) == :neg_infinity
      assert InfinityMath.add(:neg_infinity, :neg_infinity) == :neg_infinity
    end

    test "infinity plus negative infinity explodes" do
      assert_raise ArithmeticError, fn -> InfinityMath.add(:infinity, :neg_infinity) end
      assert_raise ArithmeticError, fn -> InfinityMath.add(:neg_infinity, :infinity) end
    end

    test "normal numbers" do
      assert InfinityMath.add(6, 8) == 14
      assert InfinityMath.add(-6, 8) == 2
    end
  end

  describe "subtract/2" do
    test "(neg) infinity minus anything is itself" do
      assert InfinityMath.subtract(:infinity, Enum.random(-1000..1000)) == :infinity
      assert InfinityMath.subtract(:neg_infinity, Enum.random(-1000..1000)) == :neg_infinity
      assert InfinityMath.subtract(:infinity, :neg_infinity) == :infinity
      assert InfinityMath.subtract(:neg_infinity, :infinity) == :neg_infinity
    end

    test "...except itself, that's an error" do
      assert_raise ArithmeticError, fn -> InfinityMath.subtract(:infinity, :infinity) end
      assert_raise ArithmeticError, fn -> InfinityMath.subtract(:neg_infinity, :neg_infinity) end
    end

    test "anything minus (neg) infinity is the opposite infinity" do
      assert InfinityMath.subtract(Enum.random(-1000..1000), :infinity) == :neg_infinity
      assert InfinityMath.subtract(Enum.random(-1000..1000), :neg_infinity) == :infinity
    end

    test "normal numbers" do
      assert InfinityMath.subtract(6, 8) == -2
      assert InfinityMath.subtract(-6, 8) == -14
    end
  end

  describe "compare/2" do
    test "infinity is greater than everything else" do
      assert InfinityMath.compare(:infinity, Enum.random(-1000..1000)) == :gt
      assert InfinityMath.compare(Enum.random(-1000..1000), :infinity) == :lt
      assert InfinityMath.compare(:infinity, :neg_infinity) == :gt
      assert InfinityMath.compare(:neg_infinity, :infinity) == :lt
    end

    test "negative infinity is less than everything else" do
      assert InfinityMath.compare(:neg_infinity, Enum.random(-1000..1000)) == :lt
      assert InfinityMath.compare(Enum.random(-1000..1000), :neg_infinity) == :gt
    end

    test "(negative) infinity compared to itself is equal (mathmatically weird, I know)" do
      assert InfinityMath.compare(:neg_infinity, :neg_infinity) == :eq
      assert InfinityMath.compare(:infinity, :infinity) == :eq
    end

    test "normal numbers" do
      assert InfinityMath.compare(6, 8) == :lt
      assert InfinityMath.compare(6, -8) == :gt
      assert InfinityMath.compare(42, 42) == :eq
    end
  end

  describe "sorter/2" do
    test "anything not infinity is less than infinity" do
      assert InfinityMath.sorter(:infinity, Enum.random(-1000..1000)) == false
      assert InfinityMath.sorter(Enum.random(-1000..1000), :infinity) == true
      assert InfinityMath.sorter(:infinity, :neg_infinity) == false
      assert InfinityMath.sorter(:neg_infinity, :infinity) == true
    end

    test "anything not negative infinity is greater than negative infinity" do
      assert InfinityMath.sorter(:neg_infinity, Enum.random(-1000..1000)) == true
      assert InfinityMath.sorter(Enum.random(-1000..1000), :neg_infinity) == false
    end

    test "(negative) infinity compared to itself is true" do
      assert InfinityMath.sorter(:neg_infinity, :neg_infinity) == true
      assert InfinityMath.sorter(:infinity, :infinity) == true
    end

    test "normal numbers" do
      assert InfinityMath.sorter(6, 8) == true
      assert InfinityMath.sorter(6, -8) == false
    end

    test "works with Enum.sort" do
      assert Enum.sort([1, 3, -7, :infinity, :neg_infinity, 8, 1, :neg_infinity, :infinity, 3], &InfinityMath.sorter/2) ==
               [:neg_infinity, :neg_infinity, -7, 1, 1, 3, 3, 8, :infinity, :infinity]
    end
  end
end
