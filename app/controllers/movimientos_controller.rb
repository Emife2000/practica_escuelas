class MovimientosController < ApplicationController
    def index
        @movimientos = Movimiento.order(fecha: :desc)

        if params[:mes].present?
            mes = Date.new(Date.today.year, params[:mes].to_i, 1)
            @movimientos = @movimientos.where(fecha: mes.all_month)
        end
    end

    def show
        @movimiento = Movimiento.find(params[:id])
    end

    def edit
        @movimiento = Movimiento.find(params[:id])
    end

    def update
        @movimiento = Movimiento.find(params[:id])
        if @movimiento.update(movimiento_params)
            redirect_to movimiento_path(@movimiento), notice: "Movimiento actualizado"
        else
            render :edit, status: :unprocessable_entity
        end
    end

    def destroy
        @movimiento = Movimiento.find(params[:id])
        escuela = @movimiento.escuela
        @movimiento.destroy
        redirect_to escuela_path(escuela), notice: "Movimiento borrado", status: :see_other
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
        params.require(:movimiento).permit(:tipo, :concepto, :monto, :fecha, :escuela_id, :partida)
    end
end
