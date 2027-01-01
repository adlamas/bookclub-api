class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title, null: false
      t.string :slug, null: false
      t.string :subtitle
      t.text :description
      t.integer :format, null: false, default: 0
      t.integer :status, null: false, default: 0
      t.string :language, limit: 10
      t.date :published_on
      t.string :isbn
      t.integer :duration_seconds
      t.decimal :average_rating, precision: 3, scale: 2, null: false, default: "0.0"
      t.integer :reviews_count, null: false, default: 0
      t.jsonb :metadata, null: false, default: {}

      t.timestamps
    end

    add_index :books, :slug, unique: true
    add_index :books, :isbn, unique: true, where: "isbn IS NOT NULL"
    add_index :books, [:status, :format]
  end
end
