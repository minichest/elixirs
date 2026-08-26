defmodule EdiApp.Chao do
  @moduledoc """
  simulates the chao garden
  """

  #1. spawning / hatching
  def hatch(name) do
    IO.puts("🥚 Tap... tap... CRACK! Your Chao #{name} has hatched!")
    %{
      name: name,
      type: "Neutral",
      run: 15,
      power: 15,
      swim: 15,
      fly: 15
    }
  end

  #2. feeding
  def feed(chao, :green) do
    IO.puts("🟢 #{chao.name} absorbed a Green Chaos Drive! Run stat increased!")
    Map.update!(chao, :run, &(&1 + 15))
  end

  def feed(chao, :red) do
    IO.puts("🔴 #{chao.name} absorbed a Red Chaos Drive! Power stat increased!")
    Map.update!(chao, :power, &(&1 + 15))
  end

  #3. evolution
  def check_evolution(chao) do
    cond do
      chao.run >= 25 ->
        %{chao | type: "Sonic-Style Run Chao"}
      chao.power >= 25 ->
        %{chao | type: "Knuckles-Style Power Chao"}
      true ->
        chao
    end
  end

  #4. displaying it
  def display_status(chao) do
    IO.puts("\n CHAO STATUS CARD ===")
    IO.puts("NAME: #{chao.name}")
    IO.puts("TYPE: #{chao.type}")
    IO.puts("RUN: #{chao.run}")
    IO.puts("POWER: #{chao.power}")
    IO.puts("========================")
    chao
  end
    # 5. SAVING: Serializes the map data and writes it to a file
  def save_to_file(chao, filename \\ "chao_garden.dat") do
    # Convert the Elixir map into binary data
    binary_data = :erlang.term_to_binary(chao)

    case File.write(filename, binary_data) do
      :ok ->
        IO.puts("💾 Success! #{chao.name} has been saved to #{filename}.")
        chao # Return chao so the pipeline can continue if needed
      {:error, reason} ->
        IO.puts("❌ Failed to save Chao: #{reason}")
        chao
    end
  end

  # 6. LOADING: Reads the file and reconstructs the Elixir map data
  def load_from_file(filename \\ "chao_garden.dat") do
    case File.read(filename) do
      {:ok, binary_data} ->
        chao = :erlang.binary_to_term(binary_data)
        IO.puts("✨ Welcome back! Loaded #{chao.name} from the file.")
        chao
      {:error, :enoent} ->
        IO.puts("❌ No saved Chao file found at #{filename}.")
        nil
      {:error, reason} ->
        IO.puts("❌ Error reading file: #{reason}")
        nil
    end
  end
end
