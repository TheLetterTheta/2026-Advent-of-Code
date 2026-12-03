defmodule Mix.Tasks.Day do
  use Mix.Task

  @shortdoc "Run a solution for a given day"
  @requirements ["app.start"]

  @parts %{"1" => :part1, "2" => :part2}

  @impl Mix.Task

  def run([arg]), do: run_parts(arg, [:part1, :part2])
  def run([arg, part]) when is_map_key(@parts, part), do: run_parts(arg, [@parts[part]])
  def run(_), do: Mix.raise("Expects day number and optional part: mix day <day> [1|2]")

  defp run_parts(arg, parts) do
    module = module!(arg)

    {us, data} = :timer.tc(fn -> module.input() |> module.parse() end)
    Mix.shell().info("parse: #{ms(us)}")

    Enum.each(parts, fn part ->
      Mix.shell().info("#{part}: " <> solve(module, part, data))
    end)
  end

  defp solve(module, part, data) do
    {us, solution} = :timer.tc(module, part, [data])
    "#{inspect(solution)} (#{ms(us)})"
  end

  defp module!(arg) do
    pad =
      case Integer.parse(arg) do
        {day, ""} when day in 1..25 -> day |> Integer.to_string() |> String.pad_leading(2, "0")
        _ -> Mix.raise("Expected day to be between 1 and 25")
      end

    module = Module.concat(AdventOfCode2026, "Day#{pad}")

    Code.ensure_loaded?(module) ||
      Mix.raise("#{inspect(module)} not found. Run `mix day.new #{arg}` to create")

    module
  end

  defp ms(us), do: "#{Float.round(us / 1000, 3)} ms"
end
