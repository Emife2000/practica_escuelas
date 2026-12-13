class PaginasController < ApplicationController
def inicio
  @escuelas = Escuela.all
  @maestros = Maestro.all
  @movimientos = Movimiento.all
  @ingresos = Movimiento.where(tipo: "Ingreso").sum(:monto)   # suma de todos los ingresos
  @egresos = Movimiento.where(tipo: "Egreso").sum(:monto)     # suma de todos los egresos
end
end
