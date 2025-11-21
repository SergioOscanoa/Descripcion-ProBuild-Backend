require "sinatra"
require_relative "../controllers/auth_controller"

auth = AuthController.new

post "/auth/login" do
  content_type :json
  data = JSON.parse(request.body.read, symbolize_names: true)
  auth.login(data)
end
