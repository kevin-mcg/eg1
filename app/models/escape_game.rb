class EscapeGame < ApplicationRecord
    validates :title, :presence => true
    has_many :user_answers, dependent: :destroy
end
