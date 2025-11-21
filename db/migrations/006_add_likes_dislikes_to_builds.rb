Sequel.migration do
  up do
    # Acceso directo a las columnas existentes
    cols = DB.schema(:builds).map(&:first)

    alter_table(:builds) do
      add_column :likes, Integer, default: 0 unless cols.include?(:likes)
      add_column :dislikes, Integer, default: 0 unless cols.include?(:dislikes)
    end
  end

  down do
    alter_table(:builds) do
      drop_column :likes if DB.schema(:builds).map(&:first).include?(:likes)
      drop_column :dislikes if DB.schema(:builds).map(&:first).include?(:dislikes)
    end
  end
end
