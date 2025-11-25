# 🟦 Backend – Sistema de Control de Acceso (Ruby on Rails + PostgreSQL)

Este backend corresponde a la prueba técnica de un sistema de **control de acceso para copropiedades**, desarrollado con **Ruby on Rails (API mode)** y **PostgreSQL**.  
Su función principal es gestionar **autorizaciones**, **movimientos de entrada/salida** y exponer endpoints REST para el frontend.

---

## 🚀 Tecnologías utilizadas
- Ruby 3.2.0  
- Rails 8.1.1 (API mode)  
- PostgreSQL  
- Rails Server  
- ActiveRecord

---

## 📌 Funcionalidades solicitadas en la prueba

### ✔️ 1. Registrar autorizaciones
Mediante un formulario se registran:
- Cédula  
- Nombre  
- Apellidos  
- Hora inicial  
- Hora final  
- Empresa origen  

Esto se almacena como una entidad **People** y una **Authorizations** vinculada.

---

### ✔️ 2. Registrar movimientos (Entrada / Salida)
Permite registrar un movimiento solo indicando la **cédula de la persona**.

El sistema completa automáticamente:
- Fecha y hora del movimiento  
- Sentido (1 = Entrada, 2 = Salida)  
- Placa del vehículo (opcional)  
- Mensaje (Autorizado / No autorizado)

La lógica (funcionalidades) está implementada como un **service object**:  
`app/services/movement_service.rb`.
`app/services/authorization_service.rb`.
`app/services/person_service.rb`.

---

### ✔️ 3. Listar movimientos del día
Endpoint que retorna los movimientos del día actual, incluyendo:

- Cédula  
- Nombre y apellidos  
- Fecha y hora  
- Entrada / Salida  
- Placa  
- Mensaje  

---

## 🗂️ Estructura principal
- `app/models/person.rb`  
- `app/models/authorization.rb`  
- `app/models/movement.rb`  
- `app/services/movement_service.rb`  
- `app/controllers/` (CRUD básico + endpoint personalizado)  
- `db/migrate/` (migraciones con claves foráneas)  
- `db/seeds.rb`

---

## 🔧 Instalación y ejecución

### 1️⃣ Clonar repositorio
```bash
git clone https://github.com/lmmenesessupervisa/backend-capacitacion-desarrollo
cd backend-capacitacion-desarrollo
(Se debe tener el entorno configurado con postgresql, ruby,rails, etc.)

## 🗂️ Preview

<img width="571" height="216" alt="image" src="https://github.com/user-attachments/assets/958c1724-e200-4446-b349-832f61e020c1" />


