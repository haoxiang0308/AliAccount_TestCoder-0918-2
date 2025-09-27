defmodule Greeter do
  @moduledoc """
  Модуль для приветствий.
  """

  @doc """
  Возвращает приветствие для заданного имени.
  """
  def hello(name) do
    "Привет, #{name}!"
  end
end