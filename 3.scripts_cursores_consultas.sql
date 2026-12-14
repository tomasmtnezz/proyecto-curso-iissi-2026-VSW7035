SELECT tiposevento.nombre, IFNULL(AVG(TIMESTAMPDIFF(YEAR,clientes.fechaNacimiento,entradas.fechaCompra)),0) AS edadMedia
FROM tiposevento
	LEFT JOIN eventos ON eventos.tipoEventoId = tiposevento.id
		LEFT JOIN localidades ON localidades.eventoId = eventos.id
			LEFT JOIN entradas ON entradas.localidadId = localidades.id
				LEFT JOIN clientes ON entradas.clienteId = clientes.id
	GROUP BY tiposevento.id
		ORDER BY edadMedia;


SELECT recintos.nombre, IFNULL(SUM(zonas.aforo),0) AS aforoMaximo
FROM recintos
	LEFT JOIN zonas ON zonas.recintoId = recintos.id
	GROUP BY recintos.id
		ORDER BY aforoMaximo DESC;
		

SELECT tiposevento.nombre AS tipo, eventos.nombre AS evento
FROM eventos
	JOIN tiposevento ON tiposevento.id = eventos.tipoeventoId
		JOIN localidades ON localidades.eventoId = eventos.id
			JOIN entradas ON entradas.localidadId = localidades.id
	GROUP BY eventos.id
		HAVING COUNT(entradas.id) = (
		SELECT COUNT(entradas.id) AS num
		FROM entradas
			JOIN localidades ON localidades.id = entradas.localidadId
			GROUP BY localidades.eventoId
				ORDER BY num DESC
					LIMIT 1
		);


SELECT usuarios.nombre, tiposevento.nombre, COUNT(DISTINCT localidades.eventoId) AS numEventos
FROM usuarios
	JOIN clientes ON clientes.usuarioId = usuarios.id
		JOIN entradas ON entradas.clienteId = clientes.id
			JOIN localidades ON entradas.localidadId = localidades.id
				JOIN eventos ON eventos.id = localidades.eventoId
					JOIN tiposevento ON eventos.tipoEventoId = tiposevento.id
	GROUP BY clientes.id, tiposevento.id
		HAVING numEventos >=3
			ORDER BY numEventos DESC;


SELECT eventos.nombre, 
       eventos.fecha, 
       tiposevento.nombre AS tipoEvento
FROM eventos
    JOIN tiposevento ON eventos.tipoEventoId = tiposevento.id
WHERE eventos.fecha > CURDATE()
ORDER BY eventos.fecha ASC;


SELECT eventos.nombre, IFNULL(SUM(entradas.precio), 0) AS RecaudacionTotal
FROM eventos 
     LEFT JOIN localidades ON  eventos.id = localidades.eventoId
     LEFT JOIN entradas ON localidades.id = entradas.localidadId
GROUP BY eventos.id 
ORDER BY RecaudacionTotal DESC;


SELECT usuarios.nombre, clientes.dni, COUNT(entradas.id) AS TotalEntradas, IFNULL(SUM(entradas.precio), 0) AS GastoTotal
FROM clientes
    JOIN usuarios ON clientes.usuarioId = usuarios.id
    LEFT JOIN entradas ON entradas.clienteId = clientes.id
GROUP BY clientes.id 
ORDER BY GastoTotal DESC;


SELECT usuarios.nombre, proveedores.nif, COUNT(eventos.id) AS TotalEventos
FROM proveedores
     JOIN usuarios ON proveedores.usuarioId = usuarios.id
     LEFT JOIN eventos ON proveedores.id = eventos.proveedorId
GROUP BY proveedores.id
ORDER BY TotalEventos DESC;
