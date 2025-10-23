defmodule Greeting do
  @moduledoc """
  A simple greeting module.
  """

  @doc """
  Returns a greeting message.
  """
  def hello(name) do
    "Hello, #{name}!"
  end

  @doc """
  Returns a general greeting.
  """
  def hello do
    "Hello, World!"
  end
end