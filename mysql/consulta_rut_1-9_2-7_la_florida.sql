/*
-- Query: SELECT cantidad_asistentes, duracion, lugar, hora, dia, rut_cliente, id_capacitacion
FROM capacitacion
WHERE (rut_cliente LIKE '%1%-9' OR rut_cliente LIKE '%2%-7')
  AND lugar = 'La Florida'
LIMIT 0, 1000

-- Date: 2025-08-07 23:22
*/
INSERT INTO `` (`cantidad_asistentes`,`duracion`,`lugar`,`hora`,`dia`,`rut_cliente`,`id_capacitacion`) VALUES (20,75,'La Florida','15:15','Jueves','4578912-7',4);
INSERT INTO `` (`cantidad_asistentes`,`duracion`,`lugar`,`hora`,`dia`,`rut_cliente`,`id_capacitacion`) VALUES (22,150,'La Florida','08:45','Viernes','5789123-9',5);
