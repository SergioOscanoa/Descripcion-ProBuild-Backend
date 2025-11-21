Sequel.migration do
  change do
    create_table(:build_items) do
      primary_key :id
      foreign_key :build_id, :builds
      foreign_key :item_id, :items
    end
  end
end
