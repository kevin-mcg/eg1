require "test_helper"

class EscapeGamesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @escape_game = escape_games(:one)
  end

  test "should get index" do
    get escape_games_url
    assert_response :success
  end

  test "should get new" do
    get new_escape_game_url
    assert_response :success
  end

  test "should create escape_game" do
    assert_difference("EscapeGame.count") do
      post escape_games_url, params: { escape_game: { ans1: @escape_game.ans1, ans2: @escape_game.ans2, ans3: @escape_game.ans3, desc: @escape_game.desc, question1: @escape_game.question1, question2: @escape_game.question2, question3: @escape_game.question3, title: @escape_game.title } }
    end

    assert_redirected_to escape_game_url(EscapeGame.last)
  end

  test "should show escape_game" do
    get escape_game_url(@escape_game)
    assert_response :success
  end

  test "should get edit" do
    get edit_escape_game_url(@escape_game)
    assert_response :success
  end

  test "should update escape_game" do
    patch escape_game_url(@escape_game), params: { escape_game: { ans1: @escape_game.ans1, ans2: @escape_game.ans2, ans3: @escape_game.ans3, desc: @escape_game.desc, question1: @escape_game.question1, question2: @escape_game.question2, question3: @escape_game.question3, title: @escape_game.title } }
    assert_redirected_to escape_game_url(@escape_game)
  end

  test "should destroy escape_game" do
    assert_difference("EscapeGame.count", -1) do
      delete escape_game_url(@escape_game)
    end

    assert_redirected_to escape_games_url
  end
end
