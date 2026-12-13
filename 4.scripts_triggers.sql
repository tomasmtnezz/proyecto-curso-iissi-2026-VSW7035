DROP TRIGGER IF EXISTS aforoMaximo;
DROP TRIGGER IF EXISTS mismoRecinto;
DROP TRIGGER IF EXISTS evitarReventa;
DROP TRIGGER IF EXISTS limitarPrecioEntrada;
DROP TRIGGER IF EXISTS mayorDe16;

DELIMITER //
CREATE TRIGGER aforoMaximo BEFORE INSERT ON Entradas
FOR EACH ROW
BEGIN
DECLARE total_entradas INT;
DECLARE aforo_maximo INT;
DECLARE zona_id INT;

SELECT localidades.zonaId INTO zona_id
FROM localidades
WHERE localidades.id = NEW.localidadId;

SELECT zonas.aforo INTO aforo_maximo
FROM Zonas
WHERE zonas.id=zona_id;

SELECT COUNT(entradas.id) INTO total_entradas
FROM entradas
JOIN localidades ON entradas.localidadId = localidades.id
WHERE localidades.zonaId = zona_id;

IF total_entradas >=  aforo_maximo THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Error: No pueden venderse más entradas que aforo haya en una zona';
END IF;
END//


CREATE TRIGGER mismoRecinto BEFORE INSERT ON localidades
FOR EACH ROW
BEGIN
DECLARE recinto_id INT;
DECLARE total_conflictos INT;

SELECT zonas.recintoId INTO recinto_id
FROM zonas
WHERE zonas.id=NEW.zonaId;

SELECT COUNT(*) INTO total_conflictos
FROM localidades
JOIN zonas ON localidades.zonaId=zonas.id
WHERE localidades.eventoId=NEW.eventoId
AND zonas.recintoId!=recinto_id;

IF total_conflictos >0 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Error: Un evento no puede tener asignado zonas de distintos recintos';
END IF;
END//


CREATE TRIGGER evitarReventa BEFORE INSERT ON entradas
FOR EACH ROW
BEGIN
DECLARE entradasCliente INT;
DECLARE v_eventoId INT;
SELECT localidades.eventoId INTO v_eventoId
FROM localidades
WHERE localidades.id = NEW.localidadId;
SELECT COUNT(entradas.id) INTO entradasCliente
FROM entradas
JOIN localidades ON localidades.id = entradas.localidadId
WHERE entradas.clienteId = NEW.clienteId AND localidades.eventoId = v_eventoId;

IF entradasCliente >= 6 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Error: Un cliente no puede comprar más de 6 localidades para un mismo evento';
END IF;
END//


CREATE TRIGGER limitarPrecioEntrada BEFORE INSERT ON entradas
FOR EACH ROW
BEGIN
DECLARE precioLimite DECIMAL(5,2);
SELECT localidades.precio INTO precioLimite
FROM localidades
WHERE localidades.id = NEW.localidadId;

IF NEW.precio > 3*precioLimite THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Error: El precio de una entrada no puede ser más de 3 veces mayor que el precio de la localidad';
END IF;
END//


CREATE TRIGGER mayorDe16 BEFORE INSERT ON clientes
FOR EACH ROW
BEGIN
DECLARE edadCliente INT;
SELECT (TIMESTAMPDIFF(YEAR, NEW.fechaNacimiento, CURDATE())) INTO edadCliente
FROM cllientes;

IF edadCliente < 16 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Error: Un cliente debe tener al menos 16 años';
END IF;
END//
DELIMITER ;
