class MovementService
  def self.register_movement(identification_number:, way:, vehicle_plate: nil)
    # Buscar persona por cédula
    person = Person.find_by(identification_number: identification_number)
    
    if person.nil?
      return { success: false, error: 'Persona no encontrada' }
    end

    # Buscar autorizaciones activas para esta persona
    current_time = Time.now
    current_time_str = current_time.strftime('%d-%m-%Y %H:%M')
    
    active_authorizations = person.authorizations.select do |auth|
      start_time = Time.parse(auth.start_time) rescue nil
      end_time = Time.parse(auth.end_time) rescue nil
      
      next false if start_time.nil? || end_time.nil?
      
      current_time.between?(start_time, end_time)
    end

    if active_authorizations.any?
      # Persona autorizada
      authorization = active_authorizations.first
      message = 'Autorizado'
    else
      # Persona no autorizada - crear una autorización temporal para el registro
      authorization = Authorization.create(
        person: person,
        start_time: current_time_str,
        end_time: current_time_str,
        company_origin: 'Sistema'
      )
      message = 'No autorizado'
    end

    # Crear el movimiento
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