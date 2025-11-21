Sequel.migration do
  change do
    create_table(:users) do
      primary_key :id
      String :email, null: false, unique: true
      String :password_digest, null: false
      String :nombres
      String :apellidos
      String :distrito
      String :sexo
      String :role, default: "user"
      DateTime :created_at, default: Sequel::CURRENT_TIMESTAMP
    end
  end
end
