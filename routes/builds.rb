require "sinatra"
require "json"
require_relative "../controllers/builds_controller"
require_relative "../helpers/auth_helper"

builds_controller = BuildsController.new

helpers AuthHelper

# Obtener builds aprobadas
get "/builds" do
  content_type :json
  builds_controller.list_approved
end

# Obtener mis builds
get "/builds/mine" do
  content_type :json
  user = protegido!   # <- ahora sí funciona
  builds_controller.list_by_user(user.id)
end

# Crear build
post "/builds" do
  content_type :json
  user = protegido!
  data = JSON.parse(request.body.read, symbolize_names: true)
  builds_controller.create_build(user.id, data)
end
