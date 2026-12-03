defmodule AdventOfCode2026.Day01 do
  @input_path "inputs/day01.txt"

  def input, do: File.read!(@input_path)

  @type input_type :: [integer()]
  @spec parse(binary()) :: [integer()]
  def parse(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
  end

  @spec part1(input_type()) :: integer()
  def part1(data) do
    data
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_, n} -> n end, :desc)
    |> Enum.map(fn {v, _} -> v end)
    |> Enum.take(3)
    |> Enum.product()
  end

  @spec part2(input_type()) :: integer()
  def part2(data) do
    data
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_, n} -> n end, :asc)
    |> Enum.map(fn {v, _} -> v end)
    |> Enum.take(3)
    |> Enum.product()
  end
end
