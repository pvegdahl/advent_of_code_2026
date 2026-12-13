defmodule AdventOfCode2026.Helpers do
  alias AdventOfCode2026.Queue

  def file_to_lines!(filename) do
    File.stream!(filename, [:utf8])
    |> Enum.map(&String.trim/1)
  end

  def string_to_int_list(integers_string) do
    integers_string
    |> String.split(" ", trim: true)
    |> Enum.map(&String.to_integer/1)
  end

  def reverse_map_of_lists(map_of_lists) do
    Map.to_list(map_of_lists)
    |> Enum.flat_map(fn {key, values} -> Enum.map(values, &{&1, key}) end)
    |> Enum.group_by(&elem(&1, 0), &elem(&1, 1))
    |> Map.new()
  end

  def merge_maps_with_sum(maps) do
    Enum.reduce(maps, fn map1, map2 -> Map.merge(map1, map2, fn _k, v1, v2 -> v1 + v2 end) end)
  end

  def async_chunks(inputs, func, options \\ []) do
    chunk_size = Integer.ceil_div(Enum.count(inputs), System.schedulers_online())

    inputs
    |> Enum.chunk_every(chunk_size)
    |> Task.async_stream(func, options)
    |> Enum.flat_map(fn {:ok, result} -> result end)
  end

  def stream_until_stable(stream) do
    stream
    |> Stream.scan({:unique0, :unique1}, fn next, {_previous, current} -> {current, next} end)
    |> Stream.drop(2)
    |> Stream.drop_while(fn {previous, current} -> previous != current end)
    |> Enum.at(0)
    |> elem(0)
  end

  def breadth_first_search(start, get_candidates, goal?) do
    if goal?.(start) do
      {:ok, [start]}
    else
      queue = Queue.new() |> Queue.push([start])
      seen = MapSet.new([start])
      bfs_recurse(queue, seen, get_candidates, goal?)
    end
  end

  defp bfs_recurse(queue, seen, get_candidates, goal?) do
    case Queue.pop(queue) do
      :empty ->
        :error

      {popped_queue, [next | _] = path} ->
        new_candidates =
          next
          |> get_candidates.()
          |> Enum.reject(&MapSet.member?(seen, &1))

        case Enum.filter(new_candidates, goal?) do
          [] ->
            new_paths = Enum.map(new_candidates, fn candidate -> [candidate | path] end)

            updated_seen = MapSet.union(seen, MapSet.new(new_candidates))
            updated_queue = Queue.push_many(popped_queue, new_paths)

            bfs_recurse(updated_queue, updated_seen, get_candidates, goal?)

          match ->
            {:ok, Enum.reverse([List.first(match) | path])}
        end
    end
  end
end
