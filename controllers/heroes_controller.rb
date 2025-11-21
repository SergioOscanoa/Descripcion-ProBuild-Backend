require_relative "../configs/models"

class HeroesController
  def list_all
    Hero.all.map do |h|
      {
        id: h.id,
        name: h.name,
        image: h.image
      }
    end.to_json
  end
end
