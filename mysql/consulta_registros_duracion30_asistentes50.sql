/*
-- Query: SELECT id_capacitacion, dia, cantidad_asistentes, duracion, lugar, hora
FROM capacitacion
WHERE dia IN ('Lunes', 'Miércoles', 'Viernes')
  AND cantidad_asistentes > 50
  AND duracion < 30
LIMIT 0, 1000

-- Date: 2025-08-08 03:11
*/
INSERT INTO `` (`id_capacitacion`,`dia`,`cantidad_asistentes`,`duracion`,`lugar`,`hora`) VALUES (2,'Lunes',60,25,'Puente Alto','10:30');
INSERT INTO `` (`id_capacitacion`,`dia`,`cantidad_asistentes`,`duracion`,`lugar`,`hora`) VALUES (4,'Miércoles',55,20,'La Florida','15:15');
INSERT INTO `` (`id_capacitacion`,`dia`,`cantidad_asistentes`,`duracion`,`lugar`,`hora`) VALUES (7,'Viernes',70,15,'Providencia','13:30');
INSERT INTO `` (`id_capacitacion`,`dia`,`cantidad_asistentes`,`duracion`,`lugar`,`hora`) VALUES (10,'Lunes',80,10,'Peñalolén','12:45');
