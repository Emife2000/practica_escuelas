class Escuela < ApplicationRecord
  has_many :movimientos
  validates :cct, presence: true
  validates :nombre, presence: true
end
