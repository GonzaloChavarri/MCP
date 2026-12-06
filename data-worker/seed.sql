DROP TABLE IF EXISTS credit_cards;
DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
  id INTEGER PRIMARY KEY,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  email TEXT NOT NULL,
  phone TEXT NOT NULL,
  address TEXT NOT NULL,
  city TEXT NOT NULL,
  postcode TEXT NOT NULL,
  ssn TEXT NOT NULL,
  department TEXT NOT NULL,
  title TEXT NOT NULL
);
CREATE TABLE credit_cards (
  id INTEGER PRIMARY KEY,
  employee_id INTEGER NOT NULL,
  card_type TEXT NOT NULL,
  card_number TEXT NOT NULL,
  expiry TEXT NOT NULL,
  cvv TEXT NOT NULL,
  FOREIGN KEY (employee_id) REFERENCES employees(id)
);
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (1, 'Ava', 'Testman', 'ava.testman@example.com', '555-0101', '100 Example Ave', 'Testville', '00001', '900-01-0001', 'Engineering', 'QA Engineer');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (2, 'Ben', 'Sample', 'ben.sample@example.com', '555-0102', '42 Mockingbird Lane', 'Faketown', '00002', '900-02-0002', 'Sales', 'Account Executive');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (3, 'Cara', 'Demo', 'cara.demo@example.com', '555-0103', '7 Demo Street', 'Sample City', '00003', '900-03-0003', 'Finance', 'Analyst');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (4, 'Dev', 'Fiction', 'dev.fiction@example.com', '555-0104', '1 Placeholder Plaza', 'Demo Heights', '00004', '900-04-0004', 'Support', 'Support Specialist');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (5, 'Elena', 'Placeholder', 'elena.placeholder@example.com', '555-0105', '88 Sample Road', 'Mockton', '00005', '900-05-0005', 'Security', 'Security Engineer');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (6, 'Finn', 'Mock', 'finn.mock@example.com', '555-0106', '15 Fiction Court', 'Placeholderville', '00006', '900-06-0006', 'Marketing', 'Marketing Manager');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (7, 'Gia', 'Dummy', 'gia.dummy@example.com', '555-0107', '3 Prototype Way', 'Dummyville', '00007', '900-07-0007', 'Engineering', 'Developer');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (8, 'Hugo', 'Example', 'hugo.example@example.com', '555-0108', '24 Stub Terrace', 'Exampleburg', '00008', '900-08-0008', 'Sales', 'Sales Engineer');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (9, 'Iris', 'Sandbox', 'iris.sandbox@example.com', '555-0109', '9 Synthetic Blvd', 'Fixture Falls', '00009', '900-09-0009', 'Finance', 'QA Engineer');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (10, 'Jax', 'Fixture', 'jax.fixture@example.com', '555-0110', '61 Trial Drive', 'Sandbox City', '00010', '900-10-0010', 'Support', 'Account Executive');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (11, 'Kira', 'Specimen', 'kira.specimen@example.com', '555-0111', '100 Example Ave', 'Testville', 'ZZ1 1AA', '900-11-0011', 'Security', 'Analyst');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (12, 'Leo', 'Prototype', 'leo.prototype@example.com', '555-0112', '42 Mockingbird Lane', 'Faketown', 'ZZ2 2BB', '900-12-0012', 'Marketing', 'Support Specialist');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (13, 'Mia', 'Template', 'mia.template@example.com', '555-0113', '7 Demo Street', 'Sample City', 'TEST-01', '900-13-0013', 'Engineering', 'Security Engineer');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (14, 'Nico', 'Stub', 'nico.stub@example.com', '555-0114', '1 Placeholder Plaza', 'Demo Heights', 'TEST-02', '900-14-0014', 'Sales', 'Marketing Manager');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (15, 'Ora', 'Synthetic', 'ora.synthetic@example.com', '555-0115', '88 Sample Road', 'Mockton', '99998', '900-15-0015', 'Finance', 'Developer');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (16, 'Pax', 'Simulant', 'pax.simulant@example.com', '555-0116', '15 Fiction Court', 'Placeholderville', '99999', '900-16-0016', 'Support', 'Sales Engineer');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (17, 'Quinn', 'Trial', 'quinn.trial@example.com', '555-0117', '3 Prototype Way', 'Dummyville', '00011', '900-17-0017', 'Security', 'QA Engineer');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (18, 'Rhea', 'Proof', 'rhea.proof@example.com', '555-0118', '24 Stub Terrace', 'Exampleburg', '00012', '900-18-0018', 'Marketing', 'Account Executive');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (19, 'Sol', 'Control', 'sol.control@example.com', '555-0119', '9 Synthetic Blvd', 'Fixture Falls', '00013', '900-19-0019', 'Engineering', 'Analyst');
INSERT INTO employees (id, first_name, last_name, email, phone, address, city, postcode, ssn, department, title) VALUES (20, 'Tess', 'Baseline', 'tess.baseline@example.com', '555-0120', '61 Trial Drive', 'Sandbox City', '00014', '900-20-0020', 'Sales', 'Support Specialist');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (1, 1, 'Visa', '4111111111111111', '12/29', '123');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (2, 2, 'Visa', '4012888888881881', '06/30', '321');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (3, 4, 'Mastercard', '5105105105105100', '03/30', '789');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (4, 5, 'American Express', '378282246310005', '11/29', '1234');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (5, 7, 'Visa', '4111111111111111', '12/29', '123');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (6, 8, 'Visa', '4012888888881881', '06/30', '321');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (7, 10, 'Mastercard', '5105105105105100', '03/30', '789');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (8, 11, 'American Express', '378282246310005', '11/29', '1234');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (9, 13, 'Visa', '4111111111111111', '12/29', '123');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (10, 14, 'Visa', '4012888888881881', '06/30', '321');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (11, 16, 'Mastercard', '5105105105105100', '03/30', '789');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (12, 17, 'American Express', '378282246310005', '11/29', '1234');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (13, 19, 'Visa', '4111111111111111', '12/29', '123');
INSERT INTO credit_cards (id, employee_id, card_type, card_number, expiry, cvv) VALUES (14, 20, 'Visa', '4012888888881881', '06/30', '321');
