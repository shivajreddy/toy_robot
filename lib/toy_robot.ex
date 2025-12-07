defmodule ToyRobot do
  @moduledoc """
  Documentation for `ToyRobot`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> ToyRobot.hello()
      :world

  """
  def hello do
    :world
  end

  defp get_stream_from_file(path) do
    path
    |> Path.expand()
    |> File.stream!()
    |> Stream.map(&String.trim/1)
  end

  # defp parse_command(command) do
  #   cond command do
  #     "PLACE " <> coords -> handle_place(coords)
  #     _ -> IO.puts("UNKNOWN COMMAND")
  #   end
  # end

  defp handle_place(coords) do
    coords
    |> String.split(",")
  end

  def run do
    "~/dev/toy_robot/lib/commands.txt"
    |> get_stream_from_file()
    |> Enum.each(&IO.puts/1)
  end
end

ToyRobot.run()
