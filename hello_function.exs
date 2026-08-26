defmodule Greeter do
    def say_hello(name) do
        IO.puts("Hello #{name}, welcome to Elixir!")
    end
end

Greeter.say_hello("edi")
