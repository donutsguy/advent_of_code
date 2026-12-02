defmodule FirstPuzzle do
  def call(pathfile) do
    pathfile
    |> File.read!()
    |> String.split()
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {number, count} -> {count, number} end, :desc)
    |> Enum.take(3)
    |> Enum.map(fn {number, _count} -> number end)
    |> Enum.product()
  end
end

"input.txt"
|> FirstPuzzle.call()
|> IO.inspect()
