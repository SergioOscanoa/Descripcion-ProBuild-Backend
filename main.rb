require 'sinatra'
require 'sequel'
require 'sequel/extensions/migration'
require 'jwt'
require 'dotenv/load'
require 'json'

# ===============================
# 🔥 CONFIGURACIÓN GENERAL
# ===============================
set :public_folder, File.dirname(__FILE__) + '/public'
set :views, File.dirname(__FILE__) + '/views'
set :protection, except: :frame_options
set :bind, 'localhost'
set :port, 4567

# ===============================
# 🔥 BASE DE DATOS + MODELOS
# ===============================
require_relative 'configs/database'
require_relative 'configs/models'

# ===============================
# 🔥 IMPORTAR RUTAS
# ===============================
require_relative "routes/auth"
require_relative "routes/users"
require_relative "routes/builds"
require_relative "routes/heroes"

# ===============================
# 🔥 CORS GLOBAL
# ===============================
before do
  headers 'Access-Control-Allow-Origin' => '*',
          'Access-Control-Allow-Methods' => ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
          'Access-Control-Allow-Headers' => 'Content-Type, Authorization'
end

options '*' do
  response.headers['Allow'] = 'HEAD,GET,PUT,POST,DELETE,OPTIONS'
  response.headers['Access-Control-Allow-Headers'] =
    'X-Requested-With, X-HTTP-Method-Override, Content-Type, Authorization, Cache-Control, Accept'
  200
end

# ===============================
# 🔥 RUTA DE INICIO
# ===============================
get '/' do
  content_type :json
  { message: "🚀 API ProBuild funcionando correctamente" }.to_json
end

puts "🔥 Servidor ProBuild iniciado en http://localhost:4567"
