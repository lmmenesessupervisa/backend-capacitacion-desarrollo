class Movement < ApplicationRecord
  belongs_to :authorization
  
  validates :create_time, presence: true
  validates :way, presence: true, inclusion: { in: [1, 2] } # 1: Entrada, 2: Salida
  validates :message, presence: true
end