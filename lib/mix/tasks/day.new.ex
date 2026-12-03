defmodule Mix.Tasks.Day.New do
  use Mix.Task
  import Mix.Generator

  @shortdoc "Generates a template to use for the Advent of Code"

  @impl Mix.Task
  def run([arg]) do
    case Integer.parse(arg) do
      {day, ""} when day in 1..25 -> generate(day)
      _ -> Mix.raise("Day must be a valid advent of code day. Got #{arg}")
    end
  end

  def run(_), do: Mix.raise("Expected day to generate")

  defp generate(day) do
    pad = day |> Integer.to_string() |> String.pad_leading(2, "0")
    lib_path = "lib/day#{pad}.ex"
    input_path = "inputs/day#{pad}.txt"
    assigns = [module: "AdventOfCode2026.Day#{pad}", day: day, input_path: input_path]

    if File.exists?(lib_path) do
      Mix.raise("Day #{day} has already been created")
    end

    create_file("lib/day#{pad}.ex", module_template(assigns))
    create_file(input_path, "")
  end

  embed_template(:module, ~S'''
  defmodule <%= @module %> do
    @input_path <%= inspect(@input_path) %>

    def input, do: File.read!(@input_path)

    def parse(input), do: String.split(input, "\n", trim: true)
    def part1(_data), do: raise("TODO")
    def part2(_data), do: raise("TODO")
  end
  ''')
end
