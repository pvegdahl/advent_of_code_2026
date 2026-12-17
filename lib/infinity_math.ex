defmodule AdventOfCode2026.InfinityMath do
  def add(:infinity, :neg_infinity), do: raise(ArithmeticError)
  def add(:neg_infinity, :infinity), do: raise(ArithmeticError)
  def add(:infinity, _), do: :infinity
  def add(_, :infinity), do: :infinity
  def add(:neg_infinity, _), do: :neg_infinity
  def add(_, :neg_infinity), do: :neg_infinity
  def add(a, b), do: a + b

  def subtract(:infinity, :infinity), do: raise(ArithmeticError)
  def subtract(:neg_infinity, :neg_infinity), do: raise(ArithmeticError)
  def subtract(:infinity, _), do: :infinity
  def subtract(:neg_infinity, _), do: :neg_infinity
  def subtract(_, :infinity), do: :neg_infinity
  def subtract(_, :neg_infinity), do: :infinity
  def subtract(a, b), do: a - b

  def compare(x, x), do: :eq
  def compare(:infinity, _), do: :gt
  def compare(_, :infinity), do: :lt
  def compare(:neg_infinity, _), do: :lt
  def compare(_, :neg_infinity), do: :gt
  def compare(a, b) when a < b, do: :lt
  def compare(a, b) when a > b, do: :gt

  def sorter(a, b) do
    case compare(a, b) do
      :lt -> true
      :eq -> true
      :gt -> false
    end
  end
end
