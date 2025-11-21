require "bcrypt"
require "jwt"
require_relative "../repository/base"
require_relative "../configs/models"

class AuthController
  def initialize
    @user_repo = RepositoryBase.new(User)
  end

  def login(data)
    user = @user_repo.find_all(email: data[:email]).first
    return { error: "Credenciales inválidas" }.to_json unless user

    unless BCrypt::Password.new(user.password_digest) == data[:password]
      return { error: "Credenciales inválidas" }.to_json
    end

    token = JWT.encode(
      { user_id: user.id, email: user.email },
      "MI_SUPER_CLAVE_SECRETA_123",
      "HS256"
    )

    {
      message: "Login exitoso",
      token: token,
      user: {
        id: user.id,
        email: user.email,
        nombres: user.nombres,
        apellidos: user.apellidos,
        role: user.role
      }
    }.to_json
  end
end
