class Movimiento < ApplicationRecord
    belongs_to :escuela, optional: true
    validates :escuela, presence: { message: "es obligatoria" }
    validates :tipo, presence: { message: "no puede estar vacío "}
    validates :concepto, presence: { message: "no puede estar vacío" }
    validates :monto, presence: { message: "no puede estar vacío" }
    validates :fecha, presence: { message: "no puede estar vacío" }
end
