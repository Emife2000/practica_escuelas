class Maestro < ApplicationRecord
  belongs_to :escuela
  validates :nombre, presence: true
  validates :materia, presence: true
end
