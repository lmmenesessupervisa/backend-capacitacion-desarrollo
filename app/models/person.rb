class Person < ApplicationRecord
  has_many :authorizations, dependent: :destroy
  has_many :movements, through: :authorizations
  
  validates :identification_number, presence: true, uniqueness: true
  validates :first_name, presence: true
  validates :last_name, presence: true
end