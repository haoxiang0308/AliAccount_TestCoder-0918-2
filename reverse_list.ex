defmodule ListUtils do
  @doc """
  Reverses a list.
  
  ## Examples
  
      iex> ListUtils.reverse([1, 2, 3, 4])
      [4, 3, 2, 1]
      
      iex> ListUtils.reverse([])
      []
      
      iex> ListUtils.reverse(["a", "b", "c"])
      ["c", "b", "a"]
  """
  def reverse(list) do
    Enum.reverse(list)
  end
end