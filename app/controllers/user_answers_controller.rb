class UserAnswersController < ApplicationController
    def create
        @escape_game = EscapeGame.find(params[:escape_game_id])
        puts "The user_ans_params are: #{user_ans_params}"
        puts "The user_ans1 is: #{user_ans_params[:user_ans1]}"


        # && user_ans1 == @escape_game.ans1
        if @escape_game.user_answers.create(user_ans_params) &&
            user_ans_params[:user_ans1].downcase == @escape_game.ans1.downcase &&
            user_ans_params[:user_ans2].downcase == @escape_game.ans2.downcase &&
            user_ans_params[:user_ans3].downcase == @escape_game.ans3.downcase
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
