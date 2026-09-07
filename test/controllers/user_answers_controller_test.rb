require "test_helper"

class UserAnswersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @escape_game = escape_games(:one)
  end

  # Les fixtures repondent "MyText" aux trois questions.
  def post_answers(ans1: "MyText", ans2: "MyText", ans3: "MyText")
    post escape_game_user_answers_url(@escape_game),
         params: { user_answer: { user_ans1: ans1, user_ans2: ans2, user_ans3: ans3 } }
    follow_redirect!
  end

  test "correct answers show the success notice" do
    post_answers
    assert_select "p", text: "Yay, your answers are correct!"
  end

  test "answers are compared case-insensitively" do
    post_answers(ans1: "mytext", ans2: "MYTEXT", ans3: "MyTeXt")
    assert_select "p", text: "Yay, your answers are correct!"
  end

  test "a wrong answer shows the alert" do
    post_answers(ans3: "wrong")
    assert_select "p", text: "At least one of your answers is incorrect. Try again."
  end

  test "a blank answer is rejected before comparison" do
    assert_no_difference "UserAnswer.count" do
      post_answers(ans2: "")
    end
    assert_select "p", text: "Please answer all three questions."
  end
end
