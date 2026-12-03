defmodule AdventOfCode2026.Day02 do
  @input_path "inputs/day02.txt"

  def input, do: File.read!(@input_path)
  @type color :: :red | :orange | :yellow | :green | :blue | :violet

  defp to_color("r"), do: :red
  defp to_color("o"), do: :orange
  defp to_color("y"), do: :yellow
  defp to_color("g"), do: :green
  defp to_color("b"), do: :blue
  defp to_color("v"), do: :violet

  defp to_num(:red), do: 6
  defp to_num(:orange), do: 1
  defp to_num(:yellow), do: 2
  defp to_num(:green), do: 3
  defp to_num(:blue), do: 4
  defp to_num(:violet), do: 5

  @spec parse(binary()) :: [color()]
  def parse(input) do
    input
    |> String.trim()
    |> String.graphemes()
    |> Enum.map(&to_color/1)
  end

  @spec part1([color()]) :: integer()
  def part1(data) do
    [:red | data]
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.map(fn [from, to] ->
      start = to_num(from)
      e = to_num(to)
      e = if start >= e, do: e + 6, else: e

      e - start
    end)
    |> Enum.sum()
  end

  def part2(data) do
    [:red | data]
    |> Enum.sort_by(&to_num/1, :desc)
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.map(fn [from, to] ->
      start = to_num(from)
      e = to_num(to)
      e = if start >= e, do: e + 6, else: e

      e - start
    end)
    |> Enum.sum()
  end
end
