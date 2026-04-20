class PlantingsController < ApplicationController
  def index
    @plantings = Planting.all
    @plantings_by_location = @plantings.group_by(&:actual_location)
  end

  def new
    @planting = Planting.new(seed_id: params[:seed_id])
  end


  def create
    @planting = Planting.new(planting_params)
    if @planting.save
      redirect_to plantings_path, notice: "Siker!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @planting = Planting.find(params[:id])
  end

  def update
    @planting = Planting.find(params[:id])
    if @planting.update(planting_params)
      redirect_to plantings_path, notice: "Frissitve!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @planting = Planting.find(params[:id])
    if @planting.destroy
      redirect_to plantings_path, notice: "Sikeres törlés"
    end
  end

  private

  def planting_params
    params.require(:planting).permit(
      :seed_id,
      :year,
      :actual_location,
      :inside_planting_date,
      :when_was_planted_outside,
      :notes
    )
  end
end
