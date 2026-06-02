class CreateEscapeGames < ActiveRecord::Migration[7.2]
  def change
    create_table :escape_games do |t|
      t.string :title
      t.text :desc
      t.text :question1
      t.text :ans1
      t.text :question2
      t.text :ans2
      t.text :question3
      t.text :ans3

      t.timestamps
    end
  end
end
