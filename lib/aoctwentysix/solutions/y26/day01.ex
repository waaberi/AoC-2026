defmodule Aoctwentysix.Solutions.Y26.Day01 do
  alias AoC.Input

  def parse(input, _part) do
    input
    |> Input.read!()
    |> String.split()
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
  end

  def take_mul_three(problem, order) do
    problem
    # freq is idx 1
    |> Enum.sort_by(&elem(&1, 1), order)
    |> Enum.take(3)
    # val is idx 0
    |> Enum.map(&elem(&1, 0))
    |> Enum.product()
  end

  def part_one(problem) do
    problem |> take_mul_three(:desc)
  end

  def part_two(problem) do
    problem |> take_mul_three(:asc)
  end
end
