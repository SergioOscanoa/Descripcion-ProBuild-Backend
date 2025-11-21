require_relative "database"

# =============================
# 🔥 MODELOS (Sequel ORM)
# =============================

class User < Sequel::Model(:users)
  one_to_many :builds
end

class Hero < Sequel::Model(:heroes)
  one_to_many :builds
end

class Item < Sequel::Model(:items)
  many_to_many :builds, join_table: :build_items
end

class Build < Sequel::Model(:builds)
  many_to_one :user
  many_to_one :hero
  many_to_many :items, join_table: :build_items
end

class BuildItem < Sequel::Model(:build_items)
  many_to_one :build
  many_to_one :item
end

puts "📦 Modelos cargados correctamente."
