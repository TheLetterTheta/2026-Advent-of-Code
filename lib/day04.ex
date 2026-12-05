defmodule AdventOfCode2026.Day04 do
  @input_path "inputs/day04.txt"

  def input, do: File.read!(@input_path)

  def parse(input) do
    input
    |> String.split("\n")
    |> Enum.map(fn s -> String.graphemes(s) end)
  end

  defp trim_q(chars), do: chars |> String.trim_leading("?") |> String.trim_trailing("?")

  @spec check_pattern(list(char()), list(char())) :: char()
  defp check_pattern(pattern, chars) do
    pattern
    |> Stream.cycle()
    |> Stream.zip(chars)
    |> Enum.find(fn [p, c] ->
      c != "?" and p != c
    end)
  end

  def part1(data) do
    data
    |> Enum.map(fn ch_list ->
      inner = trim_q(ch_list)
      pattern = []
    end)
    |> Enum.sum()
  end

  def part2(_data), do: raise("TODO")
end
