require "sinatra"
require_relative "../controllers/heroes_controller"

heroes = HeroesController.new

get "/heroes" do
  content_type :json
  heroes.list_all
end
