# Servicio para crear autorizaciones de forma centralizada
# Responsabilidad: Lógica de negocio para crear autorizaciones
class AuthorizationService
  def self.create_authorization(person:, start_time:, end_time:, company_origin:)
    authorization = Authorization.new(
      person: person,
      start_time: start_time,
      end_time: end_time,
      company_origin: company_origin
    )

    if authorization.save
      { success: true, authorization: authorization }
    else
      { success: false, errors: authorization.errors.full_messages }
    end
  end
end
