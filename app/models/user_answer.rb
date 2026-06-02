class UserAnswer < ApplicationRecord
  belongs_to :escape_game
  validates :user_ans1, :presence => true
  validates :user_ans2, :presence => true
  validates :user_ans3, :presence => true
end
