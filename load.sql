# ALL DATA (INSERTS)

INSERT INTO Pharmacy VALUES
(1, 'CVS Pharmacy', '123 Main St, TX', '123-456-7890', 'cvs@email.com');

INSERT INTO Drug_name VALUES
('Tylenol', '500mg', 'Painkiller');

INSERT INTO Medicine_info VALUES
(1, 'Acetaminophen', 'Tylenol');

INSERT INTO Pharmacist VALUES
(1, 1, 'John', 'Doe', '111-222-3333', 'john@pharmacy.com');

INSERT INTO Inventory VALUES
(1, 1, 100, '2026-12-31');

INSERT INTO Doctor VALUES
(1, 'Alice', 'Smith', 'LIC123', 'Cardiology', '222-333-4444', 'alice@hospital.com');

INSERT INTO Patient VALUES
(1, 'Bob', 'Brown', 'M', '2000-01-01', '333-444-5555', 'Dallas, TX', 'BlueCross');

INSERT INTO Prescribes VALUES
(1, 1, '2026-04-01', '500mg twice daily', 30);

INSERT INTO Seen VALUES
(1, 1);