class MovimientosController < ApplicationController
    def index
        @movimientos = Movimiento.all
    end
    def new
        @movimiento = Movimiento.new
    end
    def create
        @movimiento = Movimiento.new(movimiento_params)
        if @movimiento.save
            redirect_to root_path, notice: "Su movimiento fue registrado"
        else
            render :new, status: :unprocessable_entity
        end
    end
    private
    def movimiento_params
        params.require(:movimiento).permit(:tipo, :concepto, :monto, :fecha)
    end
end