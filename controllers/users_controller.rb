require "bcrypt"
require_relative "../repository/base"
require_relative "../configs/models"

class UsersController
  def initialize
    @user_repo = RepositoryBase.new(User)
  end

  def register(data)
    # Validar campos obligatorios
    required = [:email, :password, :nombres, :apellidos, :distrito, :sexo]
    missing = required.select { |k| data[k].nil? || data[k].to_s.strip.empty? }

    return { error: "Faltan campos: #{missing.join(', ')}" }.to_json unless missing.empty?

    # Verificar si el correo ya existe
    existing = @user_repo.find_all(email: data[:email]).first
    return { error: "El correo ya está registrado" }.to_json if existing

    encrypted = BCrypt::Password.create(data[:password])

    # Crear usuario
    user = @user_repo.create(
      email: data[:email],
      password_digest: encrypted,
      nombres: data[:nombres],
      apellidos: data[:apellidos],
      distrito: data[:distrito],
      sexo: data[:sexo],
      role: "user"
    )

    return { error: "Error al crear usuario (repositorio devolvió nil)" }.to_json if user.nil?

    { 
      message: "Usuario registrado",
      user: serialize_user(user)
    }.to_json
  end

  def me(user_id)
    user = User[user_id]
    return { error: "Usuario no encontrado" }.to_json unless user

    serialize_user(user).to_json
  end

  private

  def serialize_user(user)
    return nil unless user

    {
      id: user.id,
      email: user.email,
      nombres: user.nombres,
      apellidos: user.apellidos,
      distrito: user.distrito,
      sexo: user.sexo,
      role: user.role
    }
  end
end
