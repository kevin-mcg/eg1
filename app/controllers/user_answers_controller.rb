class UserAnswersController < ApplicationController
    def create
        @escape_game = EscapeGame.find(params[:escape_game_id])
        user_answer = @escape_game.user_answers.create(user_ans_params)

        if !user_answer.persisted?
            redirect_to @escape_game,
                        alert: 'Please answer all three questions.'
        elsif user_ans_params[:user_ans1].to_s.downcase == @escape_game.ans1.to_s.downcase &&
              user_ans_params[:user_ans2].to_s.downcase == @escape_game.ans2.to_s.downcase &&
              user_ans_params[:user_ans3].to_s.downcase == @escape_game.ans3.to_s.downcase
            redirect_to @escape_game,
                        notice: 'Yay, your answers are correct!'
        else
            redirect_to @escape_game,
                        alert: 'At least one of your answers is incorrect. Try again.'
        end
    end

    private

    def user_ans_params
        params.require(:user_answer).permit(:user_ans1, :user_ans2, :user_ans3)
    end
end
