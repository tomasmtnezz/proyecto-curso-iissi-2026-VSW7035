DELIMITER //
CREATE OR REPLACE PROCEDURE
	pBorrarEntradasEventoFuturo (n INT)
BEGIN
	DECLARE entrada ROW TYPE OF entradas;
	DECLARE fechaEvento DATE;
	DECLARE localidad ROW TYPE OF localidades;
	SELECT eventos.fecha INTO fechaEvento
		FROM eventos
		JOIN localidades ON eventos.id = localidades.eventoId
		WHERE localidades.id = n;
	IF (fechaEvento > CURDATE()) THEN
			DELETE FROM entradas
			WHERE entradas.localidadId = n;
	END IF;
END //


CREATE OR REPLACE PROCEDURE
	pRegistrarCliente (correo VARCHAR(255), passwd VARCHAR(255), nombreU VARCHAR(255), numero VARCHAR(9), dniU VARCHAR(9), fecha DATE)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
		BEGIN
			ROLLBACK;
			RESIGNAL;
		END;
	
	START TRANSACTION;
		INSERT INTO Usuarios(email, contraseña, nombre, telefono)
		VALUES (correo, passwd, nombreU, numero);
	
		INSERT INTO clientes(usuarioId, dni, fechaNacimiento)
		VALUES (LAST_INSERT_ID(), dniU, fecha);
	COMMIT;
END//


CREATE OR REPLACE PROCEDURE
	pCrearEventoConZonas (nombreE VARCHAR(255), fechaE DATE, tipoE INT, price DECIMAL(5,2), zona INT)
BEGIN
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
		BEGIN
			ROLLBACK;
			RESIGNAL;
		END;
		
	START TRANSACTION;
		INSERT INTO eventos(nombre, fecha, tipoEventoId)
		VALUES(nombreE, fechaE, tipoE);
		
		INSERT INTO localidades(precio, eventoId, zonaId)
		VALUES(price, LAST_INSERT_ID(), zona);
	COMMIT;
END//


CREATE OR REPLACE PROCEDURE
	pAgregarLocalidades (price DECIMAL(5,2), evento INT, zona INT)
BEGIN
	INSERT INTO localidades(precio, eventoId, zonaId)
	VALUES (price, evento, zona);
END//


CREATE OR REPLACE PROCEDURE
	pComprarEntradas (cantidad INT, price DECIMAL(5,2), localidad INT, cliente INT)
BEGIN
DECLARE i INT DEFAULT 0;
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
		ROLLBACK;
		RESIGNAL;
	END;
	
	START TRANSACTION;
		WHILE i < cantidad DO
			INSERT INTO entradas(precio, fechaCompra, localidadId, clienteId)
			VALUES (price, CURDATE(), localidad, cliente);
			SET i = i+1;
		END WHILE;
	COMMIT;
END//


CREATE OR REPLACE FUNCTION
	fEntradasLibresZona (zona INT, evento INT) RETURNS INT
BEGIN
	DECLARE ocupadas INT;
	DECLARE aforoZona INT;
	SELECT COUNT(entradas.id) INTO ocupadas
		FROM entradas
		JOIN localidades ON entradas.localidadId = localidades.id
		WHERE localidades.zonaId = zona
			AND localidades.eventoId = evento;
	
	SELECT aforo INTO aforoZona
		FROM zonas
		WHERE zonas.id = zona;
	
	RETURN aforoZona - ocupadas;
END//


CREATE OR REPLACE FUNCTION
 fRecaudacionEvento (evento INT) RETURNS DECIMAL(10,2)
BEGIN
	DECLARE total DECIMAL(10,2);
	SELECT SUM(entradas.precio) INTO total
		FROM entradas
		JOIN localidades ON entradas.localidadId = localidades.id
		WHERE localidades.eventoId = evento;
	IF (total IS NULL) THEN
		RETURN 0.00;
	END IF;
	RETURN total;
END//


CREATE OR REPLACE FUNCTION
	fEntradasClienteEvento (cliente INT, evento INT) RETURNS INT
BEGIN
	DECLARE total INT;
	SELECT COUNT(entradas.id) INTO total
		FROM entradas
		JOIN localidades ON entradas.localidadId = localidades.id
		WHERE localidades.eventoId = evento
			AND entradas.clienteId = cliente;
	RETURN total;
END//


CREATE OR REPLACE FUNCTION
	fPrecioMaximoEntrada(localidad INT) RETURNS DECIMAL(6,2)
BEGIN
	DECLARE maximo DECIMAL(6,2);
	SELECT localidades.precio INTO maximo
		FROM localidades
		WHERE localidades.id = localidad;
	RETURN maximo * 3;
END//


CREATE OR REPLACE FUNCTION
	fOcupacionEvento (evento INT) RETURNS DECIMAL (5,2)
BEGIN
	DECLARE aforoMaximo INT;
	DECLARE ocupadas INT;
	SELECT SUM(aforo) INTO aforoMaximo 
		FROM zonas
		JOIN localidades ON zonas.id = localidades.zonaId
		WHERE localidades.eventoId = evento;
	
	SELECT COUNT(entradas.id) INTO ocupadas
		FROM entradas
		JOIN localidades ON entradas.localidadId = localidades.id
		WHERE localidades.eventoId = evento;
	
	IF (aforoMaximo IS NULL OR aforoMaximo = 0) THEN
		RETURN 0.00;
	END IF;
	RETURN (ocupadas / aforoMaximo) * 100;
END//
DELIMITER ;
