class DropUpvotes < ActiveRecord::Migration[8.1]
  def change
    drop_table :upvotes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :site, null: false, foreign_key: true
      t.timestamps
      t.index [ :user_id, :site_id ], unique: true
    end
  end
end
