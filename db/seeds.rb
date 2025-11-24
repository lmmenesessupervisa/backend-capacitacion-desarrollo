# Limpiar datos
Movement.destroy_all
Authorization.destroy_all
Person.destroy_all

puts "Creando personas..."

people_data = [
  { identification_number: '1102226', first_name: 'Andres', last_name: 'Blanco' },
  { identification_number: '1100658', first_name: 'Paula', last_name: 'Nazmip' },
  { identification_number: '1110111', first_name: 'Juan', last_name: 'Lopez' },
  { identification_number: '1110856', first_name: 'Dora', last_name: 'Perez' },
  { identification_number: '1110458', first_name: 'Pedro', last_name: 'Puertas' },
  { identification_number: '11104665', first_name: 'Carlos', last_name: 'Castillo' }
]

people = {}
people_data.each do |data|
  person = Person.create!(data)
  people[data[:identification_number]] = person
  puts "Persona creada: #{person.first_name} #{person.last_name}"
end

puts "Creando autorizaciones..."

authorizations = []
auth_data = [
  { person_id: people['1102226'].id, start_time: '08:00', end_time: '18:00', company_origin: 'Empresa A' },
  { person_id: people['1100658'].id, start_time: '07:00', end_time: '17:00', company_origin: 'Empresa B' },
  { person_id: people['1110111'].id, start_time: '09:00', end_time: '19:00', company_origin: 'Empresa C' },
  { person_id: people['1110856'].id, start_time: '08:30', end_time: '17:30', company_origin: 'Empresa D' },
  { person_id: people['1110458'].id, start_time: '10:00', end_time: '16:00', company_origin: 'Empresa E' },
  { person_id: people['11104665'].id, start_time: '06:00', end_time: '15:00', company_origin: 'Empresa F' }
]

auth_data.each do |data|
  authorizations << Authorization.create!(data)
end

puts "Creando movimientos..."

today = Date.today.strftime("%d-%m-%Y")

movement_data = [
  {
    authorization_id: authorizations[0].id,
    create_time: "#{today} 08:30",
    way: 1,
    vehicle_plate: nil,
    message: "Entrada autorizada"
  },
  {
    authorization_id: authorizations[1].id,
    create_time: "#{today} 09:10",
    way: 1,
    vehicle_plate: "ABC123",
    message: "Entrada autorizada"
  },
  {
    authorization_id: authorizations[0].id,
    create_time: "#{today} 12:40",
    way: 2,
    vehicle_plate: nil,
    message: "Salida autorizada"
  },
  {
    authorization_id: authorizations[2].id,
    create_time: "#{today} 14:20",
    way: 1,
    vehicle_plate: "XYZ987",
    message: "Entrada autorizada"
  }
]

movement_data.each do |data|
  Movement.create!(data)
end

puts "¡Seeds cargados correctamente!"
puts "Total personas: #{Person.count}"
puts "Total autorizaciones: #{Authorization.count}"
puts "Total movimientos: #{Movement.count}"
