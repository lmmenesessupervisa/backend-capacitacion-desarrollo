class Authorization < ApplicationRecord
  belongs_to :person
  has_many :movements, dependent: :destroy
  
  validates :start_time, presence: true
  validates :end_time, presence: true
  validates :person_id, presence: true
end