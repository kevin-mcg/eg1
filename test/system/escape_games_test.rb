require "application_system_test_case"

class EscapeGamesTest < ApplicationSystemTestCase
  setup do
    @escape_game = escape_games(:one)
  end

  test "visiting the index" do
    visit escape_games_url
    assert_selector "h1", text: "Escape games"
  end

  test "should create escape game" do
    visit escape_games_url
    click_on "New escape game"

    fill_in "Ans1", with: @escape_game.ans1
    fill_in "Ans2", with: @escape_game.ans2
    fill_in "Ans3", with: @escape_game.ans3
    fill_in "Desc", with: @escape_game.desc
    fill_in "Question1", with: @escape_game.question1
    fill_in "Question2", with: @escape_game.question2
    fill_in "Question3", with: @escape_game.question3
    fill_in "Title", with: @escape_game.title
    click_on "Create Escape game"

    assert_text "Escape game was successfully created"
    click_on "Back"
  end

  test "should update Escape game" do
    visit escape_game_url(@escape_game)
    click_on "Edit this escape game", match: :first

    fill_in "Ans1", with: @escape_game.ans1
    fill_in "Ans2", with: @escape_game.ans2
    fill_in "Ans3", with: @escape_game.ans3
    fill_in "Desc", with: @escape_game.desc
    fill_in "Question1", with: @escape_game.question1
    fill_in "Question2", with: @escape_game.question2
    fill_in "Question3", with: @escape_game.question3
    fill_in "Title", with: @escape_game.title
    click_on "Update Escape game"

    assert_text "Escape game was successfully updated"
    click_on "Back"
  end

  test "should destroy Escape game" do
    visit escape_game_url(@escape_game)
    click_on "Destroy this escape game", match: :first

    assert_text "Escape game was successfully destroyed"
  end
end
