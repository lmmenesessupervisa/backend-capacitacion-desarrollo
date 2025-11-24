class AuthorizationsController < ApplicationController
  before_action :set_authorization, only: [:show, :update, :destroy]

  # GET /authorizations
  def index
    @authorizations = Authorization.includes(:person).all
    render json: @authorizations, include: :person
  end

  # GET /authorizations/1
  def show
    render json: @authorization, include: :person
  end

  # POST /authorizations
  def create
    # Buscar persona por cédula o crear nueva
    person = Person.find_or_initialize_by(identification_number: params[:identification_number])
    
    if person.new_record?
      person.first_name = params[:first_name]
      person.last_name = params[:last_name]
      unless person.save
        return render json: { errors: person.errors.full_messages }, status: :unprocessable_entity
      end
    end

    @authorization = Authorization.new(
      person: person,
      start_time: params[:start_time],
      end_time: params[:end_time],
      company_origin: params[:company_origin]
    )

    if @authorization.save
      render json: @authorization, include: :person, status: :created
    else
      render json: @authorization.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /authorizations/1
  def update
    if @authorization.update(authorization_params)
      render json: @authorization
    else
      render json: @authorization.errors, status: :unprocessable_entity
    end
  end

  # DELETE /authorizations/1
  def destroy
    @authorization.destroy
    head :no_content
  end

  private

  def set_authorization
    @authorization = Authorization.find(params[:id])
  end

  def authorization_params
    params.require(:authorization).permit(:person_id, :start_time, :end_time, :company_origin)
  end
end