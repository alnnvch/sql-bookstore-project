USE bookstore;

INSERT INTO customers(full_name, email, city)
VALUES 
("Elvin Klein", "elkli3@gmail.com", "Berlin"),
("James Holloway", "jamesholl@gmail.com", "Manchester"),
("Eliza Shenchenko", "elsheva@gmail.com", "Vienna"),
("Johnathan Davis", "johnnydav4@gmail.com", "Manchester"),
("Katharina Sacevic", "sacevickat@gmail.com", "Vienna"),
("Anna Mueller", "annamuller45@gmail.com", "Linz"),
("Elena Kurz", "elekurzi@gmail.com", "Salzburg"),
("Thomas Jaros", "thommyj@gmail.com", "Linz"),
("Jan Porier", "janpor@gmail.com", "Vienna"),
("Enrique Rodriguez", "rodriguezoff@gmail.com", NULL);

INSERT INTO books(title, author, price)
VALUES 
("Pride and Prejudice", "Jane Austen", 9.99),
("Dune", "Frank Herbert", 15.90),
("The Hobbit", "J.R.R. Tolkien", 13.50),
("Crime and Punishment", "Fyodor Dostoyevsky", 18.99),
("The Remains of the Day", "Kazuo Ishiguro", 7.89),
("The Trial", "Franz Kafka", 8.79),
("Frankenstein", "Mary Shelley", 11.49),
("Norwegian Wood", "Haruki Murakami", 15.00),
("Beloved", "Toni Morrison", 13.70),
("Jane Eyre", "Charlotte Bronte", 19.90),
("Wuthering Heights", "Emily Bronte", 15.99),
("Nineteen Eighty-Four", "George Orwell", 9.99),
("To Kill a Mockingbird", "Harper Lee", 12.99),
("Anna Karenina", "Lev Tolstoy", 17.90),
("The Great Gatsby", "F. Scott Fitzgerald", 20.90),
("Don Quixote", "Miguel de Cervantes", 7.89),
("Mrs Dalloway", "Virginia Woolf", 9.99),
("The Stranger", "Albert Camus", 13.79),
("Fahrenheit 451", "Ray Bradbury", 8.99),
('Animal Farm', 'George Orwell', 8.50),
('Emma', 'Jane Austen', 10.99),
('The Silmarillion', 'J.R.R. Tolkien', 16.50),
('The Plague', 'Albert Camus', 12.50);

INSERT INTO orders(customer_id, order_date)
VALUES
(3, "2025-08-09"),
(5, "2025-09-01"),
(5, "2025-09-07"),
(1, "2025-08-15"),
(7, "2025-09-30"),
(2, "2025-07-17"),
(4, "2025-08-02"),
(3, "2025-07-08"),
(9, "2025-08-19"),
(9, "2025-08-25"),
(9, "2025-07-04"),
(6, "2025-09-21"),
(8, "2025-09-13"),
(1, "2025-09-28"),
(2, "2025-07-30");

INSERT INTO items_order(order_id, book_id, quantity)
VALUES 
(1, 1, 1),
(1, 3, 2),
(2, 15, 3),
(6, 14, 1),
(3, 12, 2),
(8, 7, 1),
(4, 2, 1),
(4, 5, 1),
(7, 8, 1),
(5, 10, 2),
(9, 13, 1),
(9, 11, 1),
(12, 4, 1),
(10, 12, 1),
(14, 19, 2),
(11, 17, 1),
(4, 20, 2),
(9, 20, 1),
(13, 20, 1),
(7, 21, 1),
(12, 22, 1),
(14, 23, 2),
(11, 1, 1),
(13, 6, 2),
(15, 1, 2),
(12, 9, 1),
(2, 8, 1),
(3, 1, 1),
(5, 3, 1),
(6, 2, 1),
(7, 15, 1),
(8, 9, 2),
(10, 5, 1),
(13, 14, 1),
(14, 7, 1),
(15, 17, 1);

COMMIT;