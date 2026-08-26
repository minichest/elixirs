defmodule EdiAppTest do
  use ExUnit.Case
  doctest EdiApp

  test "greets the world" do
    assert EdiApp.hello() == :world
  end
end
