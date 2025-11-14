defmodule ExMonTest do
  use ExUnit.Case
  import ExUnit.CaptureIO

  alias ExMon.{Game, Player}

  setup do
    if Process.whereis(Game), do: Agent.stop(Game)
    :ok
  end

  describe "create_player/4" do
    test "cria um jogador com os campos esperados" do
      player = ExMon.create_player("Ana", :kick, :punch, :heal)

      assert %Player{} = player
      assert player.name == "Ana"
      assert player.life == 100
      assert player.moves == %{
               move_avg: :kick,
               move_rnd: :punch,
               move_heal: :heal
             }
    end
  end

  describe "start_game/1" do
    test "inicia o jogo e registra o estado no Game" do
      player = ExMon.create_player("Ana", :feitico, :magia, :pocao)

      _output = capture_io(fn -> ExMon.start_game(player) end)

      state = Game.info()

      assert state.status == :started
      assert state.turn == :player

      assert %Player{name: "Ana", life: 100} = state.player
      assert state.player.moves == %{
               move_avg: :feitico,
               move_rnd: :magia,
               move_heal: :pocao
             }

      assert %Player{name: "Robotinik", life: 100} = state.computer
      assert state.computer.moves == %{
               move_avg: :kick,
               move_rnd: :punch,
               move_heal: :heal
             }
    end
  end

  describe "make_move/1" do
    test "quando o jogo está em :game_over, imprime a mensagem de rodada (não falha)" do
      player = ExMon.create_player("Ana", :feitico, :magia, :pocao)
      _ = capture_io(fn -> ExMon.start_game(player) end)

      current = Game.info()
      game_over_state = %{current | status: :game_over}
      Game.update(game_over_state)

      output = capture_io(fn -> ExMon.make_move(:move_avg) end)
      assert is_binary(output) and String.length(output) > 0
    end

    test "quando a jogada é inválida, imprime mensagem de jogada inválida (não falha)" do
      player = ExMon.create_player("Ana", :feitico, :magia, :pocao)
      _ = capture_io(fn -> ExMon.start_game(player) end)

      output = capture_io(fn -> ExMon.make_move(:jogada_invalida_qualquer) end)
      assert is_binary(output) and String.length(output) > 0
    end
  end
end
