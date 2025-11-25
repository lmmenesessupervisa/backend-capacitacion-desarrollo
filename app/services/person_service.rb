# Servicio para gestión de personas
# Responsabilidad: Lógica de búsqueda y creación de personas
class PersonService
  def self.find_or_create_person(identification_number:, first_name:, last_name:)
    person = Person.find_or_initialize_by(identification_number: identification_number)

    if person.new_record?
      person.first_name = first_name
      person.last_name  = last_name

      return { success: false, errors: person.errors.full_messages } unless person.save
    end

    { success: true, person: person }
  end
end
