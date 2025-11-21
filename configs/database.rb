require 'sequel'
require 'sequel/extensions/migration'

# Conexión SQLite
DB = Sequel.sqlite('db/probuild.db')

# Ejecutar migraciones automáticamente
migrations_path = File.join(File.dirname(__FILE__), "..", "db", "migrations")

if Dir.exist?(migrations_path)
  puts "🛠 Ejecutando migraciones..."
  Sequel::Migrator.run(DB, migrations_path)
  puts "✅ Migraciones aplicadas correctamente."
else
  puts "⚠️ Carpeta de migraciones no encontrada."
end

puts "📦 Base de datos conectada."
