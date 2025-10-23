-- a. backend_dev (CRUD semua tabel)
CREATE ROLE backend_dev LOGIN PASSWORD 'ifunggul';
GRANT CONNECT ON DATABASE mydatabase TO backend_dev;
GRANT USAGE ON SCHEMA SALAM TO backend_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA SALAM TO backend_dev;
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO backend_dev;

INSERT INTO salam.mahasiswas VALUES ('003','Budi','budi@mail.com',22);
UPDATE salam.mahasiswas SET umur = 23 WHERE nim = '003';

SELECT * FROM salam.mahasiswas;

-- b. bi_dev (hanya READ/SELECT semua tabel & view)
CREATE ROLE bi_dev LOGIN PASSWORD 'ifunggul';
GRANT CONNECT ON DATABASE mydatabase TO bi_dev;
GRANT USAGE ON SCHEMA SALAM TO bi_dev;
GRANT SELECT ON ALL TABLES IN SCHEMA SALAM TO bi_dev;
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM GRANT SELECT ON TABLES TO bi_dev;

SELECT * FROM salam.mahasiswas;

INSERT INTO salam.mahasiswas VALUES ('002','Tes','tes@mail.com',21);

-- c. data_engineer (CREATE, MODIFY, DROP, CRUD semua tabel)
CREATE ROLE data_engineer LOGIN PASSWORD 'ifunggul';
GRANT CONNECT ON DATABASE mydatabase TO data_engineer;
GRANT USAGE, CREATE ON SCHEMA SALAM TO data_engineer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA SALAM TO data_engineer;
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO data_engineer;

CREATE TABLE salam.test_table (id serial primary key, nama text);
DROP TABLE salam.test_table;


