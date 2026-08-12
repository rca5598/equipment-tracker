CREATE TABLE users ( user_id SERIAL PRIMARY KEY, name VARCHAR(128) UNIQUE NOT NULL, privilege TEXT NOT NULL CHECK (privilege IN ('admin', 'user' )));
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

CREATE TABLE locations ( location_id SERIAL PRIMARY KEY, location VARCHAR(128) UNIQUE NOT NULL);
ALTER TABLE locations ENABLE ROW LEVEL SECURITY;

CREATE TABLE equipment (
equipment_id SERIAL PRIMARY KEY ,
barcode_id INTEGER UNIQUE NOT NULL,
name VARCHAR(128) NOT NULL
);
ALTER TABLE equipment ENABLE ROW LEVEL SECURITY;

CREATE TABLE equipment_movements (
movement_id SERIAL PRIMARY KEY,
equipment_id INTEGER REFERENCES equipment(equipment_id) NOT NULL,
location_from INTEGER REFERENCES locations(location_id),
location_to INTEGER REFERENCES locations(location_id) NOT NULL,
moved_by INTEGER REFERENCES users(user_id) NOT NULL,
timestamp TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
ALTER TABLE equipment_movements ENABLE ROW LEVEL SECURITY;
