# Helper para operaciones comunes con personas
# Responsabilidad: Lógica de presentación y utilidades para personas
module PersonHelper
  # Buscar persona por cédula o crearla con nombre/apellido
  def find_or_create_person(params)
    person = Person.find_or_initialize_by(identification_number: params[:identification_number])

    if person.new_record?
      person.first_name = params[:first_name]
      person.last_name  = params[:last_name]
      person.save!
    end

    person
  end
end
