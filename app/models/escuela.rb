class Escuela < ApplicationRecord
  validates :cct, presence: true
  validates :nombre, presence: true
end
