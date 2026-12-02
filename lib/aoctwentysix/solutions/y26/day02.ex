defmodule Aoctwentysix.Solutions.Y26.Day02 do
  alias AoC.Input

  def str_to_int(char) do
    case char do
      "r" -> 0
      "o" -> 1
      "y" -> 2
      "g" -> 3
      "b" -> 4
      "v" -> 5
      _ -> raise("Huh?")
    end
  end

  def parse(input, _part) do
    input
    |> Input.read!()
    |> String.trim()
    |> String.graphemes()
    |> Enum.map(&str_to_int/1)
  end

  def part_one(problem) do
    get_distance = fn final_val, state ->
      {prev_distance, init_val} = state

      # substracting 1 and adding it back makes it so that you never get a 0 as an answer.
      # other stuff remains unchanged
      distance = prev_distance + Integer.mod(final_val - init_val - 1, 6) + 1

      {distance, final_val}
    end

    {distance, _} = Enum.reduce(problem, {0, 0}, get_distance)

    distance
  end

  def part_two(problem) do
    problem
    # put red (0) first, but otherwise u sort in descending order.
    |> Enum.sort_by(fn x -> Integer.mod(-x, 6) end)
    |> part_one()
  end
end
