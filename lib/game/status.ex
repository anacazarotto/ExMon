defmodule ExMon.Game.Status do

  def print_round_message(%{status: :started} = info) do
      IO.puts("\n======= O jogo começou! =======\n")
      IO.inspect(info)
      IO.puts("------------------------")
  end

    def print_round_message(%{status: :continue, turn: player} = info) do
      IO.puts("\n======= Sua vez #{player}! =======\n")
      IO.inspect(info)
      IO.puts("------------------------")
  end

    def print_round_message(%{status: :game_over} = info) do
      IO.puts("\n======= Game Over! =======\n")
      IO.inspect(info)
      IO.puts("------------------------")
  end

  def print_wrong_move_message(move) do
    IO.puts("\n======= Movimento inválido: #{move} =======\n")
  end

  def print_move_message(:computer, :attack, damage) do
    IO.puts("\n======= O computador atacou você e causou #{damage} de dano! =======\n")
  end

  def print_move_message(:player, :attack, damage) do
    IO.puts("\n======= Você atacou o computador e causou #{damage} de dano! =======\n")
  end

  def print_move_message(_player, :heal, life) do
    IO.puts("\n======= Você curou #{life} pontos de vida! =======\n")
  end

end
