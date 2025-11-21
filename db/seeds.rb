require_relative "../configs/database"
require_relative "../configs/models"
require "bcrypt"

puts "🌱 Iniciando SEEDS..."

# ============================
# LIMPIAR BASE
# ============================
[BuildItem, Build, Item, Hero, User].each(&:truncate)
puts "🧹 Tablas vaciadas"

# ============================
# USUARIOS
# ============================
admin = User.create(
  email: "admin@probuild.com",
  password_digest: BCrypt::Password.create("admin123"),
  nombres: "Administrador",
  apellidos: "ProBuild",
  role: "admin",
  distrito: "Lima",
  sexo: "M"
)

u1 = User.create(
  email: "perroxd@gmail.com",
  password_digest: BCrypt::Password.create("123456"),
  nombres: "Pablo",
  apellidos: "XD",
  distrito: "Lima",
  sexo: "M"
)

u2 = User.create(
  email: "tubebe@gmail.com",
  password_digest: BCrypt::Password.create("123456"),
  nombres: "Tu",
  apellidos: "Bebe",
  distrito: "Huánuco",
  sexo: "F"
)

u3 = User.create(
  email: "lolita@gmail.com",
  password_digest: BCrypt::Password.create("123456"),
  nombres: "Lola",
  apellidos: "Perez",
  distrito: "Cusco",
  sexo: "F"
)

u4 = User.create(
  email: "gamer123@gmail.com",
  password_digest: BCrypt::Password.create("123456"),
  nombres: "Gamer",
  apellidos: "Pro",
  distrito: "Piura",
  sexo: "M"
)

u5 = User.create(
  email: "hookmaster@gmail.com",
  password_digest: BCrypt::Password.create("123456"),
  nombres: "Hook",
  apellidos: "Master",
  distrito: "Tacna",
  sexo: "M"
)

puts "👤 Usuarios creados"

# ============================
# HÉROES BASE
# ============================
heroes_data = [
  { name: "Anti-Mage", image: "https://images.squarespace-cdn.com/...jpg" },
  { name: "Axe", image: "https://cdn.steamstatic.com/...axe.png" },
  { name: "Nature's Prophet", image: "https://image-proxy.bo3.gg/...jpg" },
  { name: "Leshrac", image: "https://cdn.steamstatic.com/...leshrac.png" },
  { name: "Storm Spirit", image: "https://encrypted-tbn0.gstatic.com/...jpg" },
  { name: "Ember Spirit", image: "https://3.bp.blogspot.com/...jpg" },
  { name: "Magnus", image: "https://im.ziffdavisinternational.com/...jpg" },
  { name: "Pudge", image: "https://encrypted-tbn0.gstatic.com/...jpg" },
  { name: "Tiny", image: "https://cdn.steamstatic.com/...tiny.jpg" },
  { name: "Terrorblade", image: "https://static0.polygonimages.com/...jpg" }
]

heroes_hash = {}

heroes_data.each do |h|
  hero = Hero.create(h)
  heroes_hash[h[:name]] = hero
end

# ============================
# HÉROES EXTRA PARA BUILDS MOCK
# ============================
extra_heroes = [
  { name: "Tinker", image: "https://cdn.dota2.com/apps/dota2/images/heroes/tinker_full.png" },
  { name: "Invoker", image: "https://cdn.dota2.com/apps/dota2/images/heroes/invoker_full.png" },
  { name: "Io", image: "https://cdn.dota2.com/apps/dota2/images/heroes/wisp_full.png" },
  { name: "Phantom Assassin", image: "https://cdn.dota2.com/apps/dota2/images/heroes/phantom_assassin_full.png" },
  { name: "Chen", image: "https://cdn.dota2.com/apps/dota2/images/heroes/chen_full.png" }
]

extra_heroes.each do |h|
  hero = Hero.create(h)
  heroes_hash[h[:name]] = hero
end

puts "🦸 Héroes creados"

# =================================
# HELPERS
# =================================
def ensure_item(name, url)
  Item.find(name: name) || Item.create(name: name, image: url)
end

# ============================
# MOCK BUILDS COMPLETAS
# ============================
builds_data = [
  {
    hero: "Tinker",
    author: u1,
    likes: 5,
    dislikes: 800,
    items: [
      "https://static.wikia.nocookie.net/dota2_gamepedia/images/2/2a/Spirit_Vessel_icon.png",
      "https://images-ext-1.discordapp.net/...jpg",
      "https://images-ext-1.discordapp.net/...jpg",
      "https://static.wikia.nocookie.net/halflife/images/0/02/Maelstrom_Level.png",
      "https://images-ext-1.discordapp.net/...png",
      "https://images-ext-1.discordapp.net/...png"
    ]
  },
  {
    hero: "Invoker",
    author: u2,
    likes: 42,
    dislikes: 3,
    items: [
      "https://images-ext-1.discordapp.net/...png",
      "https://images-ext-1.discordapp.net/...png",
      "https://images-ext-1.discordapp.net/...png",
      "https://images-ext-1.discordapp.net/...png",
      "https://encrypted-tbn0.gstatic.com/images?...",
      "https://images-ext-1.discordapp.net/...png"
    ]
  }
]

builds_data.each do |b|
  hero = heroes_hash[b[:hero]]

  if hero.nil?
    puts "⚠ ERROR: El héroe #{b[:hero]} no existe."
    next
  end

  build = Build.create(
    user_id: b[:author].id,
    hero_id: hero.id,
    phase: "late",
    comment: "",
    status: "approved",
    likes: b[:likes],
    dislikes: b[:dislikes]
  )

  b[:items].each_with_index do |url, idx|
    item = ensure_item("item_#{build.id}_#{idx}", url)
    BuildItem.create(build_id: build.id, item_id: item.id)
  end
end

puts "🛠 Builds creadas"
puts "🌱 SEED COMPLETADO!"
