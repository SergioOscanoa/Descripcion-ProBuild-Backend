Sequel.migration do
  change do
    create_table(:items) do
      primary_key :id
      String :name, null: false
      String :image, null: false
    end
  end
end
