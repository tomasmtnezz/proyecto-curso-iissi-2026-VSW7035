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
DELIMITER ;