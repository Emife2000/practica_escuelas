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
    @escuela.destroy
    redirect_to escuelas_path, notice: "Escuela eliminada", status: :see_other
  end

  private

  def escuela_params
    params.require(:escuela).permit(:cct, :nombre, :escuela_id)
  end
end
