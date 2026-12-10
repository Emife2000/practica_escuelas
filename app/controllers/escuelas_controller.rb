class EscuelasController < ApplicationController
  def new
    @escuela = Escuela.new
  end

  def create
    @escuela = Escuela.new(escuela_params)
    if @escuela.save
      redirect_to root_path, notice: "Escuela guardada"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @escuelas = Escuela.all
  end

  def show
    @escuela = Escuela.find(params[:id])
    @movimientos = @escuela.movimientos

    if params[:mes].present?
      mes = Date.new(Date.today.year, params[:mes].to_i, 1)
      @movimientos = @movimientos.where(fecha: mes.all_month)
    end

    @ingresos = @movimientos.where(tipo: "Ingreso").sum(:monto)
    @egresos = @movimientos.where(tipo: "Egreso").sum(:monto)
    @saldo = @ingresos - @egresos
  end

  def edit
    @escuela = Escuela.find(params[:id])
  end

  def update
    @escuela = Escuela.find(params[:id])
    if @escuela.update(escuela_params)
      redirect_to escuela_path(@escuela), notice: "Cambio registrado"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
  @escuela = Escuela.find(params[:id])
  if @escuela.destroy                    # true si se borró; false si tenía movimientos
    redirect_to escuelas_path, notice: "Escuela borrada", status: :see_other
  else
    redirect_to escuela_path(@escuela), alert: "No se puede borrar: la escuela tiene movimientos", status: :see_other
  end
  end

  private

  def escuela_params
    params.require(:escuela).permit(:cct, :nombre, :escuela_id)
  end
end
