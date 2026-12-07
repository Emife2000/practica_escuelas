class MaestrosController < ApplicationController
  def destroy
    @maestro = Maestro.find(params[:id])
    @maestro.destroy
      redirect_to maestros_path, notice: "Maestro eliminado con exito", status: :see_other
  end
  def edit
    @maestro = Maestro.find(params[:id])
  end
  def update
    @maestro = Maestro.find(params[:id])
    if @maestro.update(maestro_params)
      redirect_to maestro_path(@maestro), notice: "Detalles del maestro actualizados con exito"
    else
      render :edit, status: :unprocessable_entity
    end
  end
  def show
    @maestro = Maestro.find(params[:id])
  end
  def index
    @maestros = Maestro.all
  end
  def new
    @maestro = Maestro.new
  end
  def create
    @maestro = Maestro.new(maestro_params)
    if @maestro.save
      redirect_to root_path, notice: "Maestro registrado"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def maestro_params
    params.require(:maestro).permit(:nombre, :materia, :escuela_id)
  end
end
