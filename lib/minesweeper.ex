defmodule Minesweeper do
  @moduledoc """
  Documentation for `Minesweeper`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> Minesweeper.hello()
      :world

  """
  def hello do
    Board.build(3, 4)
  end
end
