class Escuela < ApplicationRecord
  has_many :movimientos, dependent: :restrict_with_error
  has_many :maestros
  validates :cct, presence: true
  validates :nombre, presence: true

  def saldo
    ingresos = movimientos.where(tipo: "Ingreso").sum(:monto)
    egresos = movimientos.where(tipo: "Egreso").sum(:monto)
    saldo = ingresos - egresos
  end
end
