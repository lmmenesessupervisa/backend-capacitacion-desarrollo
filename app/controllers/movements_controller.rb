class MovementsController < ApplicationController
  before_action :set_movement, only: [:show, :update, :destroy]

  # GET /movements
  def index
    today = Date.today.strftime('%d-%m-%Y')

    movements = Movement.includes(authorization: :person)
                        .where("create_time LIKE ?", "#{today}%")
                        .order(created_at: :desc)

    success_response(movements, include: { authorization: { include: :person } })
  end

  # GET /movements/1
  def show
    success_response(@movement, include: { authorization: { include: :person } })
  end

  # POST /movements
  def create
    result = MovementService.register_movement(
      identification_number: params[:identification_number],
      way: params[:way],
      vehicle_plate: params[:vehicle_plate]
    )

    if result[:success]
      success_response(result[:movement], :created,
                       include: { authorization: { include: :person } })
    else
      error_response(result[:error])
    end
  end

  # PATCH/PUT /movements/1
  def update
    if @movement.update(movement_params)
      success_response(@movement)
    else
      error_response(model_errors(@movement))
    end
  end

  # DELETE /movements/1
  def destroy
    @movement.destroy
    head :no_content
  end

  private

  def set_movement
    @movement = Movement.find(params[:id])
  end

  def movement_params
    params.require(:movement).permit(:authorization_id, :create_time, :way, :vehicle_plate, :message)
  end
end
