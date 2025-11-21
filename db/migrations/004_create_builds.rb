Sequel.migration do
  change do
    create_table(:builds) do
      primary_key :id
      foreign_key :user_id, :users
      foreign_key :hero_id, :heroes

      String :phase, null: false      # "early", "mid", "late"
      String :comment, text: true
      String :status, default: "approved"   # approved, pending, rejected

      Integer :likes, default: 0
      Integer :dislikes, default: 0

      DateTime :created_at
    end
  end
end
