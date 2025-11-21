require_relative "../configs/models"

class BuildsController

  # Listar builds aprobadas
  def list_approved
    Build.where(status: "approved").all.map do |b|
      {
        hero: b.hero.name,
        hero_image: b.hero.image,
        author: b.user.email,
        likes: b.likes,
        dislikes: b.dislikes,
        items: b.items.map(&:image)
      }
    end.to_json
  end


  # Crear nueva build (requiere user_id desde la ruta)
  def create_build(user_id, data)
    build = Build.create(
      user_id: user_id,
      hero_id: data[:hero_id],
      phase: data[:phase],
      comment: data[:comment],
      status: "pending",
      likes: 0,
      dislikes: 0
    )

    # Crear items asociados
    data[:items].each do |item_id|
      BuildItem.create(build_id: build.id, item_id: item_id)
    end

    { message: "Build creada", build_id: build.id }.to_json
  end


  # Listar builds creadas por el usuario autenticado
  def list_by_user(user_id)
    Build.where(user_id: user_id).all.map do |b|
      {
        hero: b.hero.name,
        hero_image: b.hero.image,
        author: b.user.email,
        likes: b.likes,
        dislikes: b.dislikes,
        items: b.items.map(&:image)
      }
    end.to_json
  end

end
