class CreatePosts < ActiveRecord::Migration[7.0]
  def change
    create_table :posts do |t|
      t.string :title
      t.string :deck
      t.text :body
      t.string :author
      t.string :category
      t.datetime :published_at
      t.integer :reading_minutes
      t.boolean :featured, default: false, null: false

      t.timestamps
    end
  end
end
