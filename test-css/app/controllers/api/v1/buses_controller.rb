class Api::V1::BusesController < ApplicationController
  # before_action :authenticate_user!
  
  # GET /api/v1/buses
  def index
    buses = Bus.all

    formatted_buses = buses.map do |bus|
      {
        id: bus.id,
        company: bus.company,
        from: bus.from,
        to: bus.to,
        date: bus.date,
        departure_time: bus.departure_time,
        arrival_time: bus.arrival_time,
        price: bus.price.to_f,
        seat_available: bus.seat_available,
        bus_type: bus.bus_type,
        rating: bus.rating.to_f,
        amenities: bus.amenities.is_a?(String) ? JSON.parse(bus.amenities) : (bus.amenities || [])
      }
    end

    render json: formatted_buses
  end

  # GET /api/v1/buses/:id
  def show
    bus = Bus.find_by(id: params[:id])
    if bus
      render json: bus
    else
      render json: { error: "Bus not found" }, status: :not_found
    end
  end

  # POST /api/v1/buses
  def create
    bus = Bus.new(bus_params)
    if bus.save
      render json: bus, status: :created
    else
      render json: { errors: bus.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PUT/PATCH /api/v1/buses/:id
  def update
    bus = Bus.find_by(id: params[:id])
    if bus&.update(bus_params)
      render json: bus
    else
      render json: { errors: bus ? bus.errors.full_messages : ["Bus not found"] }, status: :unprocessable_entity
    end
  end

  # DELETE /api/v1/buses/:id
  def destroy
    bus = Bus.find_by(id: params[:id])
    if bus&.destroy
      render json: { message: "Bus deleted" }
    else
      render json: { error: "Bus not found" }, status: :not_found
    end
  end

  # GET /api/v1/buses
  def search
    from = params[:from]
    to = params[:to]
    date = params[:date]

    query = { from: from, to: to }
    query[:date] = date if date.present?

    results = Bus.where(query)

    formatted_results = results.map do |bus|
      {
        id: bus.id,
        company: bus.company,
        from: bus.from,
        to: bus.to,
        date: bus.date,
        departure_time: bus.departure_time,
        arrival_time: bus.arrival_time,
        price: bus.price.to_f,
        seat_available: bus.seat_available,
        bus_type: bus.bus_type,
        rating: bus.rating.to_f,
        amenities: bus.amenities.is_a?(String) ? JSON.parse(bus.amenities) : (bus.amenities || [])
      }
    end

    render json: formatted_results
  end

  private

  def bus_params
    permitted = params.require(:bus).permit(
      :company, :from, :to, :date, :departure_time, :arrival_time,
      :price, :seat_available, :bus_type, :rating, amenities: []
    )
    permitted[:amenities] = Array(permitted[:amenities])
    permitted
  end
end