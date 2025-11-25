# Helper con métodos reutilizables para autorizaciones
# Responsabilidad: Lógica de presentación y utilidades para autorizaciones
module AuthorizationHelper
  def find_active_authorization(person)
    now = Time.now

    person.authorizations.find do |auth|
      start_time = parse_time(auth.start_time)
      end_time   = parse_time(auth.end_time)

      next false if start_time.nil? || end_time.nil?

      now.between?(start_time, end_time)
    end
  end

  def create_temp_authorization(person)
    now_str = Time.now.strftime('%d-%m-%Y %H:%M')

    Authorization.create!(
      person: person,
      start_time: now_str,
      end_time: now_str,
      company_origin: 'Sistema'
    )
  end

  private

  def parse_time(value)
    Time.parse(value) rescue nil
  end
end
