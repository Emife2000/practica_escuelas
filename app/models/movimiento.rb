class Movimiento < ApplicationRecord
    validates :tipo, presence:true
    validates :concepto, presence:true
    validates :monto, presence:true
    validates :fecha, presence:true
end
