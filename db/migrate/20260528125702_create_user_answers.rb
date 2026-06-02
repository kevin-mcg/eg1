class CreateUserAnswers < ActiveRecord::Migration[7.2]
  def change
    create_table :user_answers do |t|
      t.string :user_ans1
      t.string :user_ans2
      t.string :user_ans3
      t.references :escape_game, null: false, foreign_key: true

      t.timestamps
    end
  end
end
