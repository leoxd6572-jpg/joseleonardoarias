CREATE TABLE clientes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre TEXT NOT NULL, rif TEXT UNIQUE NOT NULL,
  correo TEXT, telefono TEXT
);
CREATE TABLE solicitudes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  cliente_id INTEGER REFERENCES clientes(id),
  fecha TEXT, servicio TEXT, mercancia TEXT,
  naviera TEXT, detalle TEXT, estado TEXT DEFAULT 'Recibida'
);
