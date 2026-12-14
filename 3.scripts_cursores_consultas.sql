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


SELECT proveedores.nif, COUNT(eventos.id) AS eventosOrganizados
FROM proveedores
	JOIN eventos ON proveedores.id = eventos.proveedorId
		WHERE eventos.fecha BETWEEN DATE_SUB(CURDATE(), INTERVAL 1 YEAR) AND CURDATE()
	GROUP BY proveedores.id
		ORDER BY eventosOrganizados DESC;


SELECT eventos.nombre,
       eventos.fecha
       eventos.tipoEventoId AS TipoEvento
FROM eventos
     JOIN tiposevento ON eventos.tipoEventoId = tiposevento.id
WHERE eventos.fecha > CURDATE()
ORDER BY eventos.fecha ASC;


		
