# Helper para estandarizar respuestas JSON
# Responsabilidad: Formateo consistente de respuestas API
module JsonResponseHelper
  def success_response(data, status = :ok, **options)
    render json: data, status: status, **options
  end

  def error_response(message, status = :unprocessable_entity)
    render json: { error: message }, status: status
  end

  def model_errors(model)
    model.errors.full_messages.join(', ')
  end
end
