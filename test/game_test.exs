defmodule ExMon.GameTest do
  use ExUnit.Case

  alias ExMon.{Game, Player}

  setup do
    if Process.whereis(Game) do
      Agent.stop(Game)
    end

    :ok
  end

  describe "start/2" do
    test "inicia o jogo" do
      player = Player.build("Ana", :feitico, :magia, :pocao)
      computer = Player.build("Robotinik", :kick, :punch, :heal)

      assert {:ok, _pid} = Game.start(computer, player)
    end
  end

  describe "info/0" do
    test "retorna o status do game" do
      player = Player.build("Ana", :feitico, :magia, :pocao)
      computer = Player.build("Robotinik", :kick, :punch, :heal)

      {:ok, _pid} = Game.start(computer, player)

      expected_response = %{
        status: :started,
        player: %ExMon.Player{
          life: 100,
          moves: %{move_avg: :feitico, move_rnd: :magia, move_heal: :pocao},
          name: "Ana"
        },
        turn: :player,
        computer: %ExMon.Player{
          life: 100,
          moves: %{move_avg: :kick, move_rnd: :punch, move_heal: :heal},
          name: "Robotinik"
        }
      }

      assert expected_response == Game.info()
    end
  end

  describe "update/1" do
    test "retorna estado atualizado do jogo" do
      player = Player.build("Ana", :feitico, :magia, :pocao)
      computer = Player.build("Robotinik", :kick, :punch, :heal)

      {:ok, _pid} = Game.start(computer, player)

      expected_response = %{
        status: :started,
        player: %ExMon.Player{
          life: 100,
          moves: %{move_avg: :feitico, move_rnd: :magia, move_heal: :pocao},
          name: "Ana"
        },
        turn: :player,
        computer: %ExMon.Player{
          life: 100,
          moves: %{move_avg: :kick, move_rnd: :punch, move_heal: :heal},
          name: "Robotinik"
        }
      }

      assert expected_response == Game.info()

      new_state = %{
        status: :started,
        player: %ExMon.Player{
          life: 90,
          moves: %{move_avg: :feitico, move_rnd: :magia, move_heal: :pocao},
          name: "Ana"
        },
        turn: :player,
        computer: %ExMon.Player{
          life: 48,
          moves: %{move_avg: :kick, move_rnd: :punch, move_heal: :heal},
          name: "Robotinik"
        }
      }

      Game.update(new_state)

      expected_response = %{new_state | turn: :computer, status: :continue}

      assert expected_response == Game.info()
    end
  end
end
