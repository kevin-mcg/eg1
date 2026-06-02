class RemoveUserAnswersFromExcapeGame < ActiveRecord::Migration[7.2]
  def change
    remove_column :escape_games, :user_ans1, :string
    remove_column :escape_games, :user_ans2, :string
    remove_column :escape_games, :user_ans3, :string
  end
end
