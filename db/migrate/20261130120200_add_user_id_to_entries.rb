class AddUserIdToEntries < ActiveRecord::Migration[8.1]
  def change
    add_column :entries, :user_id, :integer
  end
end
