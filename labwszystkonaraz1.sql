CREATE TABLE IF NOT EXISTS pracownik (
    id_pracownika INT AUTO_INCREMENT PRIMARY KEY,
    imie VARCHAR(40) NOT NULL,
    nazwisko VARCHAR(60) NOT NULL,
    data_urodzenia DATE NOT NULL
);

INSERT INTO pracownik (imie, nazwisko, data_urodzenia) VALUES
('Jan', 'Kowalski', '1990-05-12'),
('Anna', 'Nowak', '1985-10-20'),
('Piotr', 'Zieliński', '1992-03-15');

UPDATE pracownik 
SET data_urodzenia = '1991-01-01' 
WHERE id_pracownika = 1;

CREATE TABLE IF NOT EXISTS zadanie (
    id_zadania INT AUTO_INCREMENT PRIMARY KEY,
    nazwa_zadania VARCHAR(150) NOT NULL,
    priorytet ENUM('normalny', 'wysoki', 'niski'),
    opis TEXT,
    pracownik INT,
    FOREIGN KEY (pracownik) REFERENCES pracownik(id_pracownika) ON DELETE SET NULL
);

ALTER TABLE zadanie MODIFY COLUMN priorytet ENUM('normalny', 'wysoki', 'niski') DEFAULT 'normalny';
 
INSERT INTO zadanie (nazwa_zadania, priorytet, opis, pracownik) VALUES 
('Projektowanie bazy danych', 'wysoki', 'Przygotowanie schematu ERD', 1), 
('Implementacja API', 'normalny', 'Stworzenie endpointów REST', 2), 
('Testy jednostkowe', 'niski', 'Napisanie testów dla modułu logowania', 3);


CREATE TABLE IF NOT EXISTS projekt (
    id_projektu INT AUTO_INCREMENT PRIMARY KEY,
    nazwa_projektu VARCHAR(150) NOT NULL,
    data_rozpoczecia DATE NOT NULL,
    data_zakonczenia DATE
);

ALTER TABLE projekt ADD COLUMN menadzer_projektu INT;
ALTER TABLE projekt ADD CONSTRAINT fk_projekt_pracownik 
    FOREIGN KEY (menadzer_projektu) REFERENCES pracownik(id_pracownika);
    
    
 INSERT INTO projekt (nazwa_projektu, data_rozpoczecia, data_zakonczenia, menadzer_projektu) VALUES
('System CRM', '2025-01-01', '2025-06-30', 1),
('Aplikacja Mobilna', '2025-02-15', NULL, 2);   


ALTER TABLE zadanie ADD COLUMN projekt INT;
ALTER TABLE zadanie ADD CONSTRAINT fk_zadanie_projekt 
    FOREIGN KEY (projekt) REFERENCES projekt(id_projektu) ON DELETE CASCADE;

UPDATE zadanie SET projekt = 1 WHERE id_zadania IN (1, 2);
UPDATE zadanie SET projekt = 2 WHERE id_zadania = 3;

CREATE TABLE status (
    id_statusu INT AUTO_INCREMENT PRIMARY KEY,
    nazwa_statusu VARCHAR(20) NOT NULL




INSERT INTO status (nazwa_statusu) VALUES
('Nowe'),
('W toku'),
('Zakończone');

CREATE TABLE zadanie_has_status (
    id_zdarzenia INT AUTO_INCREMENT PRIMARY KEY,
    id_zadania INT NOT NULL,
    id_statusu INT NOT NULL,
    data_zdarzenia DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_zadania) REFERENCES zadanie(id_zadania) ON DELETE CASCADE,
    FOREIGN KEY (id_statusu) REFERENCES status(id_statusu)
    
INSERT INTO zadanie_has_status (id_zadania, id_statusu) VALUES
(1, 1),
(2, 2),
(3, 3);

DELETE FROM projekt WHERE id_projektu = 1;

ALTER TABLE zadanie DROP FOREIGN KEY fk_zadanie_sprint;
ALTER TABLE zadanie DROP COLUMN sprint;
DROP TABLE sprint;\

ALTER TABLE projekt DROP FOREIGN KEY fk_projekt_pracownik;

ALTER TABLE zadanie DROP FOREIGN KEY zadanie_ibfk_1;

ALTER TABLE pracownik MODIFY id_pracownika INT;

ALTER TABLE pracownik DROP PRIMARY KEY;

ALTER TABLE pracownik MODIFY id_pracownika INT AUTO_INCREMENT PRIMARY KEY;

ALTER TABLE zadanie ADD CONSTRAINT zadanie_ibfk_1 

    FOREIGN KEY (pracownik) REFERENCES pracownik(id_pracownika) ON DELETE SET NULL;
    
    ALTER TABLE projekt ADD CONSTRAINT fk_projekt_pracownik 
    
    FOREIGN KEY (menadzer_projektu) REFERENCES pracownik(id_pracownika);
    
    
ALTER TABLE zadanie ADD COLUMN godziny_szacowane INT DEFAULT 8;

UPDATE zadanie SET godziny_szacowane = 4 WHERE id_zadania = 1;

UPDATE zadanie SET godziny_szacowane = 12 WHERE id_zadania = 2;

UPDATE zadanie SET godziny_szacowane = 16 WHERE id_zadania = 3;

ALTER TABLE zadanie ALTER COLUMN godziny_szacowane SET DEFAULT 6;

INSERT INTO zadanie (nazwa_zadania, priorytet, opis) VALUES 

('Zadanie testowe domyślne', 'normalny', 'Sprawdzenie wartości domyślnej');

SELECT * FROM zadanie WHERE nazwa_zadania = 'Zadanie testowe domyślne';

DELETE FROM zadanie WHERE nazwa_zadania = 'Zadanie testowe domyślne';

ALTER TABLE projekt ADD COLUMN opis_kratki VARCHAR(50);

ALTER TABLE projekt MODIFY COLUMN opis_kratki VARCHAR(200);

UPDATE projekt SET opis_kratki = 'MVP' WHERE id_projektu = 1;

UPDATE projekt SET opis_kratki = 'pilne wdrożenie' WHERE id_projektu = 2;

ALTER TABLE projekt DROP COLUMN opis_kratki;

ALTER TABLE zadanie DROP FOREIGN KEY fk_zadanie_projekt;
ALTER TABLE zadanie ADD CONSTRAINT fk_zadanie_projekt 

    FOREIGN KEY (projekt) REFERENCES projekt(id_projektu) ON DELETE SET NULL;
    
    DELETE FROM projekt WHERE id_projektu = 2;
    
    SELECT id_zadania, nazwa_zadania, projekt FROM zadanie;
    
    
    
    
    
    
    
CREATE TABLE CLIENT AS SELECT * FROM company_2025.CLIENT;

CREATE TABLE `ORDER` AS SELECT * FROM company_2025.ORDER;

CREATE TABLE EMPLOYEE AS SELECT * FROM company_2025.EMPLOYEE;
SELECT * FROM `ORDER`;
SELECT * FROM `ORDER` 
WHERE ORDER_STATUS = 5;
SELECT ORDER_ID, ORDER_STATUS 
FROM `ORDER` 
WHERE CLIENT_ID IN (1, 3, 5);

SELECT * FROM EMPLOYEE 
WHERE imie = 'Agnieszka' AND zarobki = 3900;

SELECT * FROM EMPLOYEE 
WHERE zarobki BETWEEN 5000 AND 7000;

SELECT * FROM CLIENT 
WHERE nazwa_skrocona LIKE '%eco%' AND IS_COMPANY = 1;

SELECT * FROM `ORDER` 
WHERE MONTH(ORDER_DATE) IN (6, 7);

SELECT * FROM CLIENT 
WHERE TAX_IDENTIFIER IS NOT NULL 
ORDER BY SHORT_NAME ASC;

SELECT * FROM EMPLOYEE 
ORDER BY BIRTH_DATE ASC 
LIMIT 5;

SELECT DISTINCT FIRST_NAME FROM EMPLOYEE;

SELECT CONCAT(FIRST_NAME, ' - ', LAST_NAME) AS pracownik 
FROM EMPLOYEE 
WHERE LAST_NAME LIKE 'Ko%';

SELECT LAST_NAME, SALARY 
FROM EMPLOYEE 
WHERE YEAR(HIRE_DATE) BETWEEN 2010 AND 2014;

SELECT 
    SALARY AS pensja, 
    SALARY * 0.75 AS pensja_netto, 
    SALARY * 0.25 AS kwota_podatku 
FROM EMPLOYEE;

SELECT * FROM CLIENT 
WHERE TAX_IDENTIFIER IS NULL;

SELECT SHORT_NAME 
FROM CLIENT 
WHERE SHORT_NAME LIKE 'K%' OR SHORT_NAME LIKE '%ski' 
ORDER BY SHORT_NAME DESC;

SELECT
	AVG(pensja) AS srednia_pensja
FROM EMPLOYEE;

SELECT 
	JOB_POSITION_ID,
    AVG(pensja) AS srednia_pensja,
    COUNT(*) AS liczba_pracownikow
FROM EMPLOYEE
GROUP BY JOB_POSITION_ID;

SELECT 
	DEPARTMENT_ID,
    AVG(YEAR(CURDATE()) - YEAR(DATA_URODZENIA) AS sredni_wiek
FROM EMPLOYEE
WHERE DEPARTMENT_ID IS NOT NULL
GROUP BY DEPARTMENT_ID;

SELECT 
	DEPARTMENT_ID
    SUM(pensja) AS laczna_pensja
FROM EMPLOYEE
GROUP BY DEPARTMENT_ID
ORDER BY laczna_pensja DESC;


SELECT 
	JOB_POSITION_ID,
    AVG(pensja) AS srednia_pensja
FROM EMPLOYEE
GROUP BY JOB_POSITION_ID
HAVING COUNT(*) >= 3 AND AVG(pensja) > 3000;


SELECT DEPARTMENT_ID, COUNT(DISTINCT pensja) AS liczba_roznych_pensji
FROM EMPLOYEE
GROUP BY DEPARTMENT_ID
HAVING COUNT(EMPLOYEE_ID) > 4
ORDER BY liczba_roznych_pensji ASC;


CREATE TABLE DEPARTMENT AS
SELECT * FROM copmany_2025.DEPARTMENT;

CREATE TABLE JOB_POSITION AS
SELECT * FROM company_2025.JOB_POSITION;


SELECT d.department_name, COUNT(e.employee_id) AS liczba_pracownikow
FROM DEPARTMENT d
LEFT JOIN EMPLOYEE e ON d.department_id = e.department_id
GROUP BY d.department_name;


SELECT d.department_name, e.first_name, e.last_name
FROM DEPARTMENT d
JOIN EMPLOYEE e ON d.department_id = e.department_id;

SELECT last_name, job_title
FROM employee
NATURAL JOIN job_position
WHERE birth_date BETWEEN '1990-01-01' AND '1999-12-31';


SELECT first_name, last_name
FROM employee e
JOIN job_position j ON e.job_id = j.job_id
WHERE j.job_title = 'Magazynier'
ORDER BY birth_date DESC
LIMIT 5;

SELECT c1.short_name AS klient_1, c2.short_name AS klient_2
FROM client c1
JOIN client c2 ON c1.client_id = c2.client_id - 5;


SELECT j.JOB_TITLE, AVG(e.salary) AS srednie_zarobki
FROM employee e
JOIN job_position j ON e.job_id = j.job_id
JOIN DEPARTMENT d ON e.department_id = d.department_id
WHERE d.DEPARTMENT_NAME NOT IN ('IT', 'HR')
GROUP BY j.job_title
HAVING COUNT(e.EMPLOYEE_ID) > 3;	


SELECT c.*
FROM CLIENT c
LEFT JOIN ORDERS o ON c.CLIENT_ID = o.CLIENT_ID
WHERE o.ORDER_ID IS NULL;

SELECT u.UNIT_NAME
FROM INVENTORY i
RIGHT JOIN UNITS u ON i.UNIT_ID = u.UNIT_ID
WHERE i.UNIT_ID IS NULL;

SELECT 
    p.PRODUCT_NAME,
    AVG(p.SELLING_PRICE - p.PURCHASE_PRICE) AS SREDNIA_ROZNICA
FROM PRODUCTS p
INNER JOIN ORDER_ITEMS oi ON p.PRODUCT_ID = oi.PRODUCT_ID
GROUP BY p.PRODUCT_ID, p.PRODUCT_NAME
ORDER BY SREDNIA_ROZNICA DESC;

SELECT 
    p.PRODUCT_NAME,
    AVG(oi.UNIT_PRICE - p.COST_PRICE) AS SREDNIA_ROZNICA
FROM PRODUCTS p
INNER JOIN ORDER_ITEMS oi ON p.PRODUCT_ID = oi.PRODUCT_ID
GROUP BY p.PRODUCT_ID, p.PRODUCT_NAME
ORDER BY SREDNIA_ROZNICA DESC;

SELECT DISTINCT d.DEPARTMENT_NAME
FROM DEPARTMENTS d
JOIN EMPLOYEES e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID
JOIN ORDERS o ON e.EMPLOYEE_ID = o.EMPLOYEE_ID;


SELECT 
    d.DEPARTMENT_NAME, 
    SUM(o.ORDER_VALUE) AS LACZNA_WARTOSC
FROM DEPARTMENTS d
JOIN EMPLOYEES e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID
JOIN ORDERS o ON e.EMPLOYEE_ID = o.EMPLOYEE_ID
GROUP BY d.DEPARTMENT_NAME;

SELECT 
    d.DEPARTMENT_NAME, 
    s.STATUS_NAME, 
    SUM(o.ORDER_VALUE) AS LACZNA_WARTOSC
FROM DEPARTMENTS d
JOIN EMPLOYEES e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID
JOIN ORDERS o ON e.EMPLOYEE_ID = o.EMPLOYEE_ID
JOIN ORDER_STATUSES s ON o.STATUS_ID = s.STATUS_ID
GROUP BY d.DEPARTMENT_NAME, s.STATUS_NAME;

SELECT CONCAT(product_name, ' (', description, ')') AS full_product_info
FROM products;

SELECT CONCAT_WS(', ', product_id, product_name, category_id, price, stock, description) AS all_columns_comma
FROM products;

SELECT 
    d.department_name,
    GROUP_CONCAT(CONCAT(e.first_name, ' ', e.last_name) SEPARATOR ', ') AS employees_list
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

SELECT 
    c.category_name,
    GROUP_CONCAT(p.product_name SEPARATOR ', ') AS unsold_products
FROM categories c
JOIN products p ON c.category_id = p.category_id
WHERE p.product_id NOT IN (
    SELECT DISTINCT product_id 
    FROM order_items
)
GROUP BY c.category_id, c.category_name;

SELECT 
    order_id, 
    CASE 
        WHEN status_id IN (3, 4, 7, 10) THEN 'Zakończone'
        ELSE 'Inny'
    END AS status_opis
FROM orders;

SELECT 
    p.product_name, 
    CASE 
        WHEN i.amount = 0 THEN 'Brak'
        WHEN i.amount > 0 AND i.amount < 10 THEN 'Mała ilość'
        WHEN i.amount > 9 AND i.amount <= 30 THEN 'Średnia ilość'
        WHEN i.amount > 30 THEN 'Duża ilość'
        ELSE 'Brak' -- zabezpieczenie dla wartości NULL lub ujemnych
    END AS dostepnosc
FROM products p
JOIN inventory i ON p.product_id = i.product_id;

SELECT 
    IFNULL(tax_identifier, 'Klient indywidualny') AS typ_klienta
FROM client;

SELECT 
    city, 
    LEFT(postal_code, 2) AS postal_prefix
FROM client_address;

SELECT DISTINCT 
    city, 
    LEFT(postal_code, 2) AS postal_prefix
FROM client_address
ORDER BY city, postal_prefix;

SELECT 
    city, 
    GROUP_CONCAT(DISTINCT LEFT(postal_code, 2) SEPARATOR ', ') AS unique_prefixes
FROM client_address
GROUP BY city;

SELECT 
    TRIM(
        REPLACE(
            REPLACE(
                REPLACE(street, 'ul.', ''), 
                'al.', ''
            ), 
            'ulica', ''
        )
    ) AS clean_street
FROM client_address;

SELECT 
    REGEXP_REPLACE(
        REGEXP_REPLACE(street, '^(ul\\.|al\\.|ulica)\\s*', '', 'i'), 
        '\\s+[0-9]+.*$', ''
    ) AS street_name_only
FROM client_address;

SELECT 
	c.full_name,
    a.street,
    LENGTH(a.street) AS dlugosc_ulicy,
    LEFT(a.street, 5) AS pierwsze_5_liter
FROM CLIENT c
JOIN CLIENT_ADDRESS a ON c.CLIENT_ID = a.client_id;

SELECT 
    c.short_name,
    t.address_type_name
FROM client_address a
JOIN clients c ON a.client_id = c.client_id
LEFT JOIN address_types t ON a.address_type_id = t.address_type_id;

SELECT 
    p.product_name,
    c.category_name,
    LEFT(p.product_name, 3) AS skrot_nazwy
FROM products p
JOIN categories c ON p.category_id = c.category_id;

SELECT DISTINCT 
	p.product_name,
    p.description
FROM products 
JOIN order_items oi ON p.product_id = oi.product_id;

SELECT DISTINCT 
	p.product_name,
    p.description
FROM products
JOIN order_items oi ON p.product_id = oi.product_id;

SELECT 
	c.full_name,
    o.order_number,
    o.order_date,
    DATEDIFF(CURDATE(), o.order_date) AS dni_od_zamowienia
FROM client c
JOIN orders o ON c.client_id = o.client_id;


SELECT 
	o.order_number,
    o.order_date,
    DATE_ADD(o.order_date, INTERVAL 14 DAY) AS termin_platnosci
FROM orders o 
JOIN order_status os ON o.status_id = os_status_id
WHERE os.status_name NOT IN ('Zwrocone', 'Zamkniete');


SELECT 
	e.first_name,
    e.last_name,
    e.hire_date,
    DAYNAME(e.hire_date) AS dzien_tygodnia,
    d.department_name
FROM employee e 
LEFT JOIN department d ON e.department_id = d.department_id;


SELECT 
	c.full_name,
    DATEDIFF(MAX(o.order_date), MIN(o.order_date)) AS roznica_dni
FROM client c
LEFT JOIN orders o ON c.client_id = o.client_id
GROUP BY c.client_id, c.full_name;

SELECT 
    c.short_name,
    GROUP_CONCAT(CONCAT_WS(' ', ca.street, ca.postal_code, ca.city) SEPARATOR ', ') AS adresy
FROM client c
LEFT JOIN client_address ca ON c.client_id = ca.client_id
GROUP BY c.client_id, c.short_name;


SELECT 
    city,
    GROUP_CONCAT(DISTINCT LEFT(postal_code, 2) SEPARATOR ', ') AS prefiksy
FROM client_address
GROUP BY city;

SELECT 
    CONCAT(e.last_name, ' ', e.first_name) AS pracownik,
    d.department_name,
    DATEDIFF(CURDATE(), e.hire_date) AS dni_od_zatrudnienia
FROM employee e
LEFT JOIN department d ON e.department_id = d.department_id;

SELECT 
    CONCAT(c.full_name, ' - ', c.short_name) AS klient,
    GROUP_CONCAT(RIGHT(o.order_number, 3) SEPARATOR ', ') AS ostatnie_cyfry_zamowien
FROM client c
LEFT JOIN orders o ON c.client_id = o.client_id
GROUP BY c.client_id, c.full_name, c.short_name;

SELECT 
    first_name,
    last_name,
    CONCAT(
        LOWER(LEFT(first_name, 3)),
        UPPER(RIGHT(last_name, 4)),
        CHAR_LENGTH(first_name) + CHAR_LENGTH(last_name)
    ) AS haslo
FROM employee;

Lab 9

SELECT 
	first_name,
    last_name,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS ranking_pensji
FROM employee;

SELECT 
	first_name,
    last_name,
    salary,
    SUM(salary) OVER () AS calkowita_suma_pensji
FROM employee;

SELECT 
	e.last_name,
    p.product_name,
    SUM(op.price * op.amount) OVER (PARTITION BY e.employee_id) AS suma_sprzedazy_pracownika,
    RANK() OVER (ORDER BY (op.price * op.amount) DESC) AS ranking_zamowienia 
FROM order_position op
JOIN `order` o ON op.order_id = o.order_id
JOIN employee e ON o.employee_id = e.employee_id
JOIN product p ON op.product_id = p.product_id;

skonczylem na zad 3 lab 9




	

















































