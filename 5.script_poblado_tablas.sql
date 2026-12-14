DELETE FROM Entradas;
DELETE FROM Localidades;
DELETE FROM Eventos;
DELETE FROM Zonas;
DELETE FROM Recintos;
DELETE FROM TiposEvento;
DELETE FROM Proveedores;
DELETE FROM Clientes;
DELETE FROM Usuarios;

ALTER TABLE Usuarios AUTO_INCREMENT = 1;
ALTER TABLE Clientes AUTO_INCREMENT = 1;
ALTER TABLE Proveedores AUTO_INCREMENT = 1;
ALTER TABLE TiposEvento AUTO_INCREMENT = 1;
ALTER TABLE Recintos AUTO_INCREMENT = 1;
ALTER TABLE Zonas AUTO_INCREMENT = 1;
ALTER TABLE Eventos AUTO_INCREMENT = 1;
ALTER TABLE Localidades AUTO_INCREMENT = 1;
ALTER TABLE Entradas AUTO_INCREMENT = 1;

INSERT INTO Usuarios (email, contraseña, nombre, telefono) VALUES
('laura.gomez@email.com', 'pass1234', 'Laura Gómez', '611223344'),
('carlos.ruiz@email.com', 'pass1234', 'Carlos Ruiz', '622334455'),
('marta.sanz@email.com', 'pass1234', 'Marta Sanz', '633445566'),
('diego.lopez@email.com', 'pass1234', 'Diego López', '644556677'),
('contacto@liveevents.es', 'prov1234', 'Live Events España', '911223344'),
('info@teatroproducciones.es', 'prov1234', 'Teatro Producciones', '933445566');

INSERT INTO Clientes (usuarioId, dni, fechaNacimiento) VALUES
(1, '12345678A', '1998-05-14'), 
(2, '23456789B', '2004-09-20'), 
(3, '34567890C', '1985-02-10'), 
(4, '45678901D', '2008-03-15'); 

INSERT INTO Proveedores (nif, usuarioId) VALUES
('B12345678', 5),
('B87654321', 6);

INSERT INTO TiposEvento (nombre) VALUES
('Concierto'),
('Teatro'),
('Deporte'),
('Danza');

INSERT INTO Recintos (nombre, ubicacion) VALUES
('WiZink Center', 'Av. Felipe II, Madrid'),
('Teatro Lope de Vega', 'Gran Vía 57, Madrid'),
('Pabellón Sur', 'Calle Industria 12, Sevilla');

INSERT INTO Zonas (nombre, aforo, recintoId) VALUES
('Pista General', 100, 1),    
('Grada VIP', 20, 1),         
('Patio de Butacas', 50, 2),  
('Anfiteatro', 30, 2);        

INSERT INTO Eventos (nombre, fecha, proveedorId, tipoEventoId) VALUES
('Noche de Rock Indie', '2026-06-15', 1, 1),     
('El Fantasma de la Ópera', '2026-10-20', 2, 2), 
('Festival Electrónica 2027', '2027-04-10', 1, 1), 
('Torneo Exhibición Tenis', '2027-05-22', 1, 3); 

INSERT INTO Localidades (precio, eventoId, zonaId) VALUES
(45.00, 1, 1), 
(90.00, 1, 2), 
(35.00, 2, 3), 
(25.00, 2, 4),
(60.00, 3, 1);

INSERT INTO Entradas (precio, fechaCompra, localidadId, clienteId) VALUES
(45.00, '2026-05-01', 1, 1),
(45.00, '2026-05-01', 1, 1),
(90.00, '2026-05-10', 2, 2),
(120.00, '2026-05-15', 1, 3), 
(45.00, '2026-06-01', 1, 4),
(35.00, '2026-09-12', 3, 3),
(35.00, '2026-09-12', 3, 3),
(25.00, '2026-10-01', 4, 1),
(60.00, '2026-12-01', 5, 2),
(60.00, '2026-12-05', 5, 4);
