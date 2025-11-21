require "sinatra"
require "jwt"
require_relative "../controllers/users_controller"

users = UsersController.new

post "/users/register" do
  content_type :json
  data = JSON.parse(request.body.read, symbolize_names: true)
  users.register(data)
end

get "/users/me" do
  content_type :json

  token = request.env["HTTP_AUTHORIZATION"]&.split(" ")&.last
  halt 401, { error: "Token requerido" }.to_json unless token

  begin
    decoded = JWT.decode(token, "MI_SUPER_CLAVE_SECRETA_123", true, algorithm: "HS256").first
    users.me(decoded["user_id"])
  rescue JWT::DecodeError
    halt 401, { error: "Token inválido" }.to_json
  end
end
