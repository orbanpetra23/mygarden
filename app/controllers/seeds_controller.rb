class SeedsController < ApplicationController
  helper_method :sort_column, :sort_direction

  def index
    @seeds = Seed.order("#{sort_column} #{sort_direction}")
  end

  def new
    @seed = Seed.new
  end

  def create
    @seed = Seed.new(seed_params)
    if @seed.save
      redirect_to seeds_path, notice: "Sikeresen elmentetted az új magot!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @seed = Seed.find(params[:id])
  end

  def update
    @seed = Seed.find(params[:id])
    if @seed.update(seed_params)
      redirect_to seeds_path, notice: "A mag adatai sikeresen frissültek!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @seed = Seed.find(params[:id])
    if @seed.destroy
      redirect_to seeds_path, notice: "Törölve"
    end
  end

  private

  def seed_params
   params.require(:seed).permit(
    :name,
    :brand,
    :start_method,
    :recommended_location,
    :when_to_plant_outside,
    :when_to_plant_inside,
    :quantity_available,
    :seed_notes
    )
  end

  def sort_column
    allowed_columns = [ "name", "brand", "start_method", "recommended_location", "quantity_available" ]

    if allowed_columns.include?(params[:sort])
      params[:sort]
    else
      "name"
    end
  end

  def sort_direction
    allowed_directions = [ "asc", "desc" ]

    if allowed_directions.include?(params[:direction])
      params[:direction]
    else
      "asc"
    end
  end
end
