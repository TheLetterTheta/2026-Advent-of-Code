defmodule AdventOfCode2026.Day03 do
  @input_path "inputs/day03.txt"

  def input, do: File.read!(@input_path)
  @type point :: {non_neg_integer(), non_neg_integer()}

  @spec parse(binary()) :: [point()]
  def parse(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.with_index()
    |> Enum.flat_map(fn {line, row} ->
      line
      |> String.graphemes()
      |> Enum.with_index()
      |> Enum.filter(fn {char, _col} -> char == "#" end)
      |> Enum.map(fn {_char, col} -> {row, col} end)
    end)
  end

  @spec part1([point()]) :: integer()
  def part1(data) do
    points = MapSet.new(data)

    data
    |> Enum.group_by(fn {_row, col} -> col end, fn {row, _col} -> row end)
    |> Enum.map(fn {col, rows_in_col} ->
      rows_in_col
      |> Enum.map(fn row ->
        rows_in_col
        # Only rows below the current row
        |> Enum.filter(fn row2 -> row < row2 end)
        |> Enum.filter(fn row2 ->
          dist = row2 - row
          # Get bottom right corner
          corner_col = col + dist
          {row, corner_col} in points and {row2, corner_col} in points
        end)
        |> Enum.count()
      end)
      |> Enum.sum()
    end)
    |> Enum.sum()
  end

  @spec part2([point()]) :: integer()
  def part2(data) do
    points = MapSet.new(data)

    data
    |> Enum.map(fn {row, col} ->
      data
      |> Enum.filter(fn {top_right_row, top_right_col} ->
        top_right_row >= row and top_right_col > col
      end)
      |> Enum.filter(fn
        {top_right_row, top_right_col} ->
          # MAAAAAAATH
          dx = top_right_col - col
          dy = top_right_row - row

          {row - dx, col + dy} in points and
            {top_right_row - dx, top_right_col + dy} in points
      end)
      |> Enum.count()
    end)
    |> Enum.sum()
  end
end
