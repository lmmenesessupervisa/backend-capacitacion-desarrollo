class ApplicationController < ActionController::API
  include JsonResponseHelper

  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  rescue_from ActiveRecord::RecordInvalid, with: :record_invalid

  def health
    success_response({ status: 'OK', message: 'SuperAccess API funcionando' })
  end

  private

  def record_not_found
    error_response('Registro no encontrado', :not_found)
  end

  def record_invalid(exception)
    error_response(exception.record.errors.full_messages, :unprocessable_entity)
  end
end
