class AuthorizationsController < ApplicationController
  before_action :set_authorization, only: [:show, :update, :destroy]

  # GET /authorizations
  def index
    authorizations = Authorization.includes(:person).all
    success_response(authorizations, include: :person)
  end

  # GET /authorizations/1
  def show
    success_response(@authorization, include: :person)
  end

  # POST /authorizations
  def create
    person_result = PersonService.find_or_create_person(
      identification_number: params[:identification_number],
      first_name: params[:first_name],
      last_name: params[:last_name]
    )

    return error_response(person_result[:errors]) unless person_result[:success]

    auth_result = AuthorizationService.create_authorization(
      person: person_result[:person],
      start_time: params[:start_time],
      end_time: params[:end_time],
      company_origin: params[:company_origin]
    )

    if auth_result[:success]
      success_response(auth_result[:authorization], :created, include: :person)
    else
      error_response(auth_result[:errors])
    end
  end

  # PATCH/PUT /authorizations/1
  def update
    if @authorization.update(authorization_params)
      success_response(@authorization)
    else
      error_response(model_errors(@authorization))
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
