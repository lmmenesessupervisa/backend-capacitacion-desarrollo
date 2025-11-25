# Servicio para registrar movimientos de personas
# Responsabilidad: Lógica compleja de registro de movimientos con validaciones de autorización
class MovementService
  def self.register_movement(identification_number:, way:, vehicle_plate: nil)
    # Busca la persona por cédula
    person = Person.find_by(identification_number: identification_number)
    return { success: false, error: 'Persona no encontrada' } if person.nil?

    current_time = Time.now
    current_time_str = current_time.strftime('%d-%m-%Y %H:%M')

    # Verifica autorizaciones activas (lógica de negocio compleja)
    active_authorizations = person.authorizations.select do |auth|
      start_time = Time.parse(auth.start_time) rescue nil
      end_time = Time.parse(auth.end_time) rescue nil
      start_time && end_time && current_time.between?(start_time, end_time)
    end
    # Crea autorización temporal si no hay activas
    if active_authorizations.any?
      authorization = active_authorizations.first
      message = 'Autorizado'
    else
      authorization = Authorization.create(
        person: person,
        start_time: current_time_str,
        end_time: current_time_str,
        company_origin: 'Sistema'
      )
      message = 'No autorizado'
    end
    # Registra el movimiento
    movement = Movement.create(
      authorization: authorization,
      create_time: current_time_str,
      way: way,
      vehicle_plate: vehicle_plate,
      message: message
    )

    if movement.persisted?
      { success: true, movement: movement }
    else
      { success: false, error: movement.errors.full_messages }
    end
  end
end
