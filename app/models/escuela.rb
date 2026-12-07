class Escuela < ApplicationRecord
  has_many :movimientos
  has_many :maestros
  validates :cct, presence: true
  validates :nombre, presence: true
end
