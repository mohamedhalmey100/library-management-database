CREATE DATABASE LibraryDB;
USE LibraryDB;


CREATE TABLE AUTHORS (
    author_id      INT            PRIMARY KEY AUTO_INCREMENT,
    first_name     VARCHAR(50)    NOT NULL,
    last_name      VARCHAR(50)    NOT NULL,
    biography      VARCHAR(500),
    birth_date     DATE
);

CREATE TABLE CATEGORIES (
    category_id    INT            PRIMARY KEY AUTO_INCREMENT,
    category_name  VARCHAR(100)   NOT NULL UNIQUE,
    description    VARCHAR(255)
);

CREATE TABLE BOOKS (
    book_id            INT           PRIMARY KEY AUTO_INCREMENT,
    title              VARCHAR(200)  NOT NULL,
    isbn               VARCHAR(20)   UNIQUE,
    publication_year   INT           CHECK (publication_year BETWEEN 1000 AND 2100),
    edition            VARCHAR(20),
    copies_available   INT           NOT NULL DEFAULT 1 CHECK (copies_available >= 0),
    total_copies       INT           NOT NULL DEFAULT 1 CHECK (total_copies >= 1),
    author_id          INT           NOT NULL,
    category_id        INT           NOT NULL,
    FOREIGN KEY (author_id)   REFERENCES AUTHORS(author_id)     ON DELETE RESTRICT,
    FOREIGN KEY (category_id) REFERENCES CATEGORIES(category_id) ON DELETE RESTRICT
);

CREATE TABLE MEMBERS (
    member_id          INT           PRIMARY KEY AUTO_INCREMENT,
    first_name         VARCHAR(50)   NOT NULL,
    last_name          VARCHAR(50)   NOT NULL,
    email              VARCHAR(100)  NOT NULL UNIQUE,
    phone              VARCHAR(20),
    address            VARCHAR(255),
    membership_status  ENUM('active', 'suspended', 'expired') NOT NULL DEFAULT 'active',
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE STAFF (
    staff_id    INT           PRIMARY KEY AUTO_INCREMENT,
    first_name  VARCHAR(50)   NOT NULL,
    last_name   VARCHAR(50)   NOT NULL,
    email       VARCHAR(100)  NOT NULL UNIQUE,
    role        VARCHAR(50)   NOT NULL,
    hire_date   DATE          NOT NULL
);


CREATE TABLE BORROWING_TRANSACTIONS (
    transaction_id  INT     PRIMARY KEY AUTO_INCREMENT,
    borrow_date     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_date        DATE    NOT NULL,
    return_date     DATE,
    fine_amount     DECIMAL(8,2) DEFAULT 0.00,
    status          ENUM('borrowed', 'returned', 'overdue') NOT NULL DEFAULT 'borrowed',
    member_id       INT     NOT NULL,
    book_id         INT     NOT NULL,
    staff_id        INT     NOT NULL,
    FOREIGN KEY (member_id) REFERENCES MEMBERS(member_id) ON DELETE RESTRICT,
    FOREIGN KEY (book_id)   REFERENCES BOOKS(book_id)     ON DELETE RESTRICT,
    FOREIGN KEY (staff_id)  REFERENCES STAFF(staff_id)    ON DELETE RESTRICT
);


CREATE TABLE FINES (
    fine_id          INT            PRIMARY KEY AUTO_INCREMENT,
    amount           DECIMAL(8,2)   NOT NULL CHECK (amount > 0),
    reason           VARCHAR(255)   NOT NULL,
    payment_date     DATE,
    payment_status   ENUM('unpaid', 'paid') NOT NULL DEFAULT 'unpaid',
    transaction_id   INT            NOT NULL UNIQUE,  
    FOREIGN KEY (transaction_id) REFERENCES BORROWING_TRANSACTIONS(transaction_id) ON DELETE CASCADE
);


CREATE TABLE RESERVATIONS (
    reservation_id    INT    PRIMARY KEY AUTO_INCREMENT,
    reservation_date  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status            ENUM('pending', 'fulfilled', 'cancelled') NOT NULL DEFAULT 'pending',
    expiry_date       DATE   NOT NULL,
    member_id         INT    NOT NULL,
    book_id           INT    NOT NULL,
    FOREIGN KEY (member_id) REFERENCES MEMBERS(member_id) ON DELETE RESTRICT,
    FOREIGN KEY (book_id)   REFERENCES BOOKS(book_id)     ON DELETE RESTRICT
);


-----------------------------------------------------------------------------

INSERT INTO AUTHORS (first_name, last_name, biography, birth_date) VALUES
('Naguib',    'Mahfouz',   'Egyptian Nobel Prize-winning novelist.',        '1911-12-11'),
('Taha',      'Hussein',   'Iconic Egyptian writer and intellectual.',      '1889-11-14'),
('J.K.',      'Rowling',   'British author of the Harry Potter series.',   '1965-07-31'),
('George',    'Orwell',    'English novelist known for 1984 and Animal Farm.', '1903-06-25'),
('Yusuf',     'Idris',     'Egyptian short-story writer and playwright.',   '1927-05-19'),
('Agatha',    'Christie',  'English crime writer, Queen of Mystery.',       '1890-09-15'),
('Gabriel',   'Garcia Marquez', 'Colombian novelist, magical realism.',    '1927-03-06'),
('Khaled',    'Hosseini',  'Afghan-American novelist.',                     '1965-03-04'),
('Isaac',     'Asimov',    'American science fiction author.',              '1920-01-02'),
('Paulo',     'Coelho',    'Brazilian lyricist and novelist.',              '1947-08-24');


INSERT INTO CATEGORIES (category_name, description) VALUES
('Novel',          'Long-form fictional narrative works.'),
('Science Fiction','Speculative fiction about science and technology.'),
('Mystery',        'Fiction centered on solving crimes or puzzles.'),
('History',        'Books covering historical events and figures.'),
('Self-Help',      'Books aimed at personal development.'),
('Children',       'Books written for young readers.');


INSERT INTO BOOKS (title, isbn, publication_year, edition, copies_available, total_copies, author_id, category_id) VALUES
('Midaq Alley',               '978-0-385-26478-1', 1947, '1st', 3, 3, 1, 1),
('Palace Walk',               '978-0-385-26466-8', 1956, '1st', 2, 3, 1, 1),
('The Days',                  '978-977-416-121-2', 1929, '2nd', 1, 2, 2, 4),
('Harry Potter and the Sorcerers Stone', '978-0-439-70818-8', 1997, '1st', 4, 4, 3, 6),
('1984',                      '978-0-452-28423-4', 1949, '3rd', 2, 2, 4, 2),
('Animal Farm',               '978-0-452-28424-1', 1945, '2nd', 3, 3, 4, 1),
('The Cheapest Nights',       '978-977-416-200-4', 1954, '1st', 1, 2, 5, 1),
('Murder on the Orient Express','978-0-06-207350-4', 1934, '5th', 2, 3, 6, 3),
('One Hundred Years of Solitude','978-0-06-093488-2', 1967, '1st', 1, 2, 7, 1),
('The Kite Runner',           '978-1-59448-000-3', 2003, '1st', 3, 3, 8, 1),
('Foundation',                '978-0-553-29335-7', 1951, '2nd', 2, 2, 9, 2),
('The Alchemist',             '978-0-06-231500-7', 1988, '4th', 4, 4, 10, 5);


INSERT INTO MEMBERS (first_name, last_name, email, phone, address, join_date, membership_status) VALUES
('Ahmed',   'Hassan',   'ahmed.hassan@email.com',   '01012345678', 'Cairo, Egypt',        '2023-01-15', 'active'),
('Sara',    'Mohamed',  'sara.mohamed@email.com',   '01123456789', 'Alexandria, Egypt',   '2023-03-22', 'active'),
('Omar',    'Ali',      'omar.ali@email.com',       '01234567890', 'Giza, Egypt',         '2022-11-01', 'active'),
('Nour',    'Ibrahim',  'nour.ibrahim@email.com',   '01098765432', 'Cairo, Egypt',        '2023-06-10', 'active'),
('Kareem',  'Youssef',  'kareem.youssef@email.com', '01187654321', 'Mansoura, Egypt',     '2022-08-05', 'suspended'),
('Layla',   'Samir',    'layla.samir@email.com',    '01276543210', 'Cairo, Egypt',        '2023-09-30', 'active'),
('Tarek',   'Mahmoud',  'tarek.mahmoud@email.com',  '01365432109', 'Aswan, Egypt',        '2021-05-20', 'expired'),
('Hana',    'Farouk',   'hana.farouk@email.com',    '01454321098', 'Cairo, Egypt',        '2024-01-05', 'active');


INSERT INTO STAFF (first_name, last_name, email, role, hire_date) VALUES
('Mona',   'Adel',    'mona.adel@library.com',   'Librarian',          '2019-03-01'),
('Hesham', 'Nasser',  'hesham.nasser@library.com','Senior Librarian',   '2015-07-15'),
('Dina',   'Ramzy',   'dina.ramzy@library.com',  'Librarian',          '2021-09-01'),
('Wael',   'Saber',   'wael.saber@library.com',  'Library Assistant',  '2022-01-10');


INSERT INTO BORROWING_TRANSACTIONS (borrow_date, due_date, return_date, fine_amount, status, member_id, book_id, staff_id) VALUES
('2024-01-10', '2024-01-24', '2024-01-22', 0.00,  'returned', 1, 1,  1),
('2024-02-05', '2024-02-19', '2024-02-20', 5.00,  'returned', 2, 4,  2),
('2024-03-01', '2024-03-15', NULL,         0.00,  'borrowed', 3, 5,  1),
('2024-03-10', '2024-03-24', NULL,         15.00, 'overdue',  4, 8,  3),
('2024-04-01', '2024-04-15', '2024-04-14', 0.00,  'returned', 1, 12, 2),
('2024-04-05', '2024-04-19', NULL,         0.00,  'borrowed', 6, 10, 4),
('2024-04-10', '2024-04-24', '2024-04-28', 20.00, 'returned', 8, 2,  1),
('2024-05-01', '2024-05-15', NULL,         0.00,  'borrowed', 2, 11, 3),
('2024-05-05', '2024-05-19', NULL,         10.00, 'overdue',  3, 6,  2),
('2024-05-10', '2024-05-24', '2024-05-23', 0.00,  'returned', 6, 9,  1);


INSERT INTO FINES (amount, reason, payment_date, payment_status, transaction_id) VALUES
(5.00,  'Returned 1 day late.',      '2024-02-21', 'paid',   2),
(15.00, 'Book overdue by 6+ days.',  NULL,         'unpaid', 4),
(20.00, 'Returned 4 days late.',     '2024-04-30', 'paid',   7),
(10.00, 'Book overdue.',             NULL,         'unpaid', 9);


INSERT INTO RESERVATIONS (reservation_date, status, expiry_date, member_id, book_id) VALUES
('2024-05-01', 'pending',   '2024-05-08', 1, 7),
('2024-05-02', 'fulfilled', '2024-05-09', 4, 12),
('2024-05-03', 'pending',   '2024-05-10', 8, 5),
('2024-05-04', 'cancelled', '2024-05-11', 2, 9),
('2024-05-05', 'pending',   '2024-05-12', 6, 3);


------------------------------------------------------------------


INSERT INTO AUTHORS (first_name, last_name, biography, birth_date)
VALUES ('Ahdaf', 'Soueif', 'Egyptian-British novelist and political commentator.', '1950-03-23');


INSERT INTO MEMBERS (first_name, last_name, email, phone, address, join_date, membership_status)
VALUES ('Yasmine', 'Khalil', 'yasmine.khalil@email.com', '01512345678', 'Cairo, Egypt', CURDATE(), 'active');



UPDATE BORROWING_TRANSACTIONS
SET return_date = '2024-05-20',
    status      = 'returned',
    fine_amount = 0.00
WHERE transaction_id = 3;


UPDATE BOOKS
SET copies_available = copies_available + 1
WHERE book_id = 5;


UPDATE MEMBERS
SET membership_status = 'suspended'
WHERE member_id = 4;


UPDATE FINES
SET payment_status = 'paid',
    payment_date   = '2024-01-1'
WHERE fine_id = 2;


DELETE FROM RESERVATIONS
WHERE reservation_id = 5 AND status = 'pending';


DELETE FROM MEMBERS
WHERE member_id = 7 AND membership_status = 'expired';



SELECT *
FROM BORROWING_TRANSACTIONS
WHERE status = 'borrowed';


SELECT member_id, first_name, last_name, email, membership_status
FROM MEMBERS
WHERE membership_status = 'active';


----------------------------------------------------------------------

SELECT
    b.book_id,
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author_name,
    c.category_name,
    b.copies_available,
    b.total_copies
FROM BOOKS b
Inner jOIN AUTHORS    a ON b.author_id   = a.author_id
Inner jOIN CATEGORIES c ON b.category_id = c.category_id
ORDER BY c.category_name, b.title;



SELECT
    m.member_id,
    CONCAT(m.first_name, ' ', m.last_name)   AS member_name,
    b.title  AS book_title,
    bt.borrow_date,
    bt.due_date,
    bt.return_date,
    bt.status,
    bt.fine_amount
FROM BORROWING_TRANSACTIONS bt
Inner JOIN MEMBERS m ON bt.member_id = m.member_id
Inner JOIN BOOKS   b ON bt.book_id   = b.book_id
ORDER BY bt.borrow_date DESC;



SELECT
    m.member_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.email,
    f.amount,
    f.reason,
    f.payment_status,
    bt.borrow_date,
    bt.due_date
FROM FINES f
Inner JOIN BORROWING_TRANSACTIONS bt ON f.transaction_id = bt.transaction_id
Inner JOIN MEMBERS m  ON bt.member_id = m.member_id
WHERE f.payment_status = 'unpaid'
ORDER BY f.amount DESC;



SELECT
    c.category_name,
    COUNT(bt.transaction_id) AS total_borrows
FROM CATEGORIES c
Inner JOIN BOOKS b  ON c.category_id = b.category_id
Inner JOIN BORROWING_TRANSACTIONS bt ON b.book_id = bt.book_id
GROUP BY c.category_name
ORDER BY total_borrows DESC;



SELECT
    m.member_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    COUNT(bt.transaction_id) AS books_borrowed
FROM MEMBERS m
Inner JOIN BORROWING_TRANSACTIONS bt ON m.member_id = bt.member_id
GROUP BY m.member_id, member_name
ORDER BY books_borrowed DESC
LIMIT 5;



SELECT
    m.member_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    SUM(f.amount) AS total_fines,
    SUM(CASE WHEN f.payment_status = 'unpaid' THEN f.amount ELSE 0 END) AS unpaid_fines
FROM MEMBERS m
Inner JOIN BORROWING_TRANSACTIONS bt ON m.member_id     = bt.member_id
Inner JOIN FINES f  ON bt.transaction_id = f.transaction_id
GROUP BY m.member_id, member_name
ORDER BY total_fines DESC;



SELECT
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author,
    b.copies_available,
    b.total_copies,
    (b.total_copies - b.copies_available)  AS copies_out
FROM BOOKS b
Inner JOIN AUTHORS a ON b.author_id = a.author_id
ORDER BY b.copies_available ASC;



SELECT
    AVG(amount)   AS avg_fine_amount,
    MIN(amount)   AS min_fine,
    MAX(amount)   AS max_fine,
    SUM(amount)   AS total_collected,
    COUNT(fine_id)   AS total_fines
FROM FINES;



SELECT
    bt.transaction_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.phone,
    b.title,
    bt.due_date,
    DATEDIFF('2024-05-12', bt.due_date)    AS days_overdue,
    bt.fine_amount
FROM BORROWING_TRANSACTIONS bt
Inner JOIN MEMBERS m ON bt.member_id = m.member_id
Inner JOIN BOOKS   b ON bt.book_id   = b.book_id
WHERE bt.status = 'overdue'
ORDER BY days_overdue DESC;



SELECT
    s.staff_id,
    CONCAT(s.first_name, ' ', s.last_name) AS staff_name,
    s.role,
    COUNT(bt.transaction_id) AS transactions_handled
FROM STAFF s
LEFT JOIN BORROWING_TRANSACTIONS bt ON s.staff_id = bt.staff_id
GROUP BY s.staff_id, staff_name, s.role
ORDER BY transactions_handled DESC;



SELECT
    r.reservation_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    b.title,
    b.copies_available,
    r.reservation_date,
    r.expiry_date,
    r.status
FROM RESERVATIONS r
Inner JOIN MEMBERS m ON r.member_id = m.member_id
Inner JOIN BOOKS   b ON r.book_id   = b.book_id
WHERE r.status = 'pending'
ORDER BY r.reservation_date;



SELECT
    b.book_id,
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author,
    b.publication_year
FROM BOOKS b
Inner JOIN AUTHORS a ON b.author_id = a.author_id
WHERE b.book_id NOT IN (
    SELECT DISTINCT book_id FROM BORROWING_TRANSACTIONS
);

