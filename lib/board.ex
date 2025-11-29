defmodule Tile do
  @enforce_keys [:is_bomb]
  defstruct [:is_bomb, is_revealed: false, count_bombs: 0, is_flag: false]
end

defmodule Board do
  def build(row_count, col_count) do
    tile_count = row_count * col_count - 1

    board_map =
      0..(tile_count - 1)
      |> Enum.reduce(%{}, fn i, acc ->
        row = div(i, col_count)
        col = rem(i, row_count)

        Map.put_new(
          acc,
          {row, col},
          %Tile{
            is_bomb: is_bomb(100)
          }
        )
      end)

    populate_board_with_bomb_counts(row_count, col_count, board_map)
  end

  defp is_bomb(bomb_rate_percent) do
    :rand.uniform(100) <= bomb_rate_percent
  end

  defp populate_board_with_bomb_counts(row_count, col_count, board_map) do
    tile_count = row_count * col_count

    0..(tile_count - 1)
    |> Enum.reduce(board_map, fn i, acc ->
      row = div(i, col_count)
      col = rem(i, row_count)
      key = {row, col}

      curr_tile = Map.get(board_map, key)

      Map.put(acc, key, %{curr_tile | count_bombs: count_bombs(acc, row, col)})
    end)
  end

  defp count_bombs(board_map, row, col) do
    neighbor_offsets = [
      {-1, -1},
      {-1, 0},
      {-1, 1},
      {0, -1},
      {0, 1},
      {1, -1},
      {1, 0},
      {1, 1}
    ]

    Enum.count(neighbor_offsets, fn {row_offset, col_offset} ->
      key = {row + row_offset, col + col_offset}

      case Map.get(board_map, key) do
        %Tile{is_bomb: true} -> true
        _ -> false
      end
    end)
  end
end
