# Temporary table creation (not recommended for production)
ActiveRecord::Base.connection.execute(<<~SQL)
  CREATE TABLE IF NOT EXISTS authors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(255),
    created_at TIMESTAMP,
    updated_at TIMESTAMP
  );
  
  CREATE TABLE IF NOT EXISTS books (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title VARCHAR(255),
    published BOOLEAN,
    author_id INTEGER,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (author_id) REFERENCES authors(id)
  );
SQL

# Find or create authors
jk_rowling = Author.find_or_create_by!(name: "J.K. Rowling")
george_orwell = Author.find_or_create_by!(name: "George Orwell")
new_author = Author.find_or_create_by!(name: "New Author")

# Find or create books (only if they don't exist)
books_data = {
  "J.K. Rowling" => [
    { title: "Harry Potter and the Philosopher's Stone", published: true },
    { title: "The Casual Vacancy", published: false }
  ],
  "George Orwell" => [
    { title: "1984", published: true },
    { title: "Homage to Catalonia", published: false }
  ]
}

books_data.each do |author_name, books|
  author = Author.find_by!(name: author_name)
  books.each do |book_attrs|
    author.books.find_or_create_by!(book_attrs)
  end
end