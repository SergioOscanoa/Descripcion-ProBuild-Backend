require "jwt"

module AuthHelper
  def protegido!
    token = request.env["HTTP_AUTHORIZATION"]&.split(" ")&.last

    puts "🔍 TOKEN RECIBIDO: #{token.inspect}"

    halt 401, { error: "Token requerido" }.to_json unless token

    begin
      decoded = JWT.decode(
        token,
        "MI_SUPER_CLAVE_SECRETA_123",
        true,
        { algorithm: "HS256" }
      ).first

      puts "🟢 DECODED JWT: #{decoded.inspect}"
      puts "🔐 SECRET KEY: #{ENV['SECRET_KEY']}"

      @usuario_actual = User[decoded["user_id"]]

      puts "👤 USUARIO DESDE JWT: #{@usuario_actual.inspect}"

      halt 401, { error: "Token inválido" }.to_json unless @usuario_actual

      @usuario_actual
    rescue => e
      puts "❌ ERROR AL DECODIFICAR TOKEN: #{e.message}"
      halt 401, { error: "Token inválido" }.to_json
    end
  end
end
