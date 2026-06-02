class EscapeGamesController < ApplicationController
  before_action :set_escape_game, only: %i[ show edit update destroy ]

  # GET /escape_games or /escape_games.json
  def index
    @escape_games = EscapeGame.all
  end

  # GET /escape_games/1 or /escape_games/1.json
  def show
  end

  # GET /escape_games/new
  def new
    @escape_game = EscapeGame.new
  end

  # GET /escape_games/1/edit
  def edit
  end

  # POST /escape_games or /escape_games.json
  def create
    @escape_game = EscapeGame.new(escape_game_params)

    respond_to do |format|
      if @escape_game.save
        format.html { redirect_to @escape_game, notice: "Escape game was successfully created." }
        format.json { render :show, status: :created, location: @escape_game }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @escape_game.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /escape_games/1 or /escape_games/1.json
  def update
    respond_to do |format|
      if @escape_game.update(escape_game_params)
        format.html { redirect_to @escape_game, notice: "Escape game was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @escape_game }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @escape_game.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /escape_games/1 or /escape_games/1.json
  def destroy
    @escape_game.destroy!

    respond_to do |format|
      format.html { redirect_to escape_games_path, notice: "Escape game was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def validate_user_ans(answer_in_db)
    name = params[:name]
    # further processing and saving to database
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_escape_game
      @escape_game = EscapeGame.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def escape_game_params
      params.require(:escape_game).permit(:title, :desc, :question1, :ans1, :question2, :ans2, :question3, :ans3)
    end

    # def user_params
    #   params.require(:user).permit( :user_ans1, :user_ans2, :user_ans3)
    # end
end
