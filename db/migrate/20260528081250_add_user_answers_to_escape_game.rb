class AddUserAnswersToEscapeGame < ActiveRecord::Migration[7.2]
  def change
    add_column :escape_games, :user_ans1, :string
    add_column :escape_games, :user_ans2, :string
    add_column :escape_games, :user_ans3, :string
  end
end
