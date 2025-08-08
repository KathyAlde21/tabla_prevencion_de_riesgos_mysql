**_<h1 align="center">:vulcan_salute: Proyecto Asesorias en Prevencion de Riesgos MySQL :computer:</h1>_**

**<h3>:blue_book: Contexto:</h3>**

- Una empresa de asesorías en prevención de riesgos necesita contar con un sistema de información que le permita administrar los principales procesos que se llevan a cabo en ella día a día.
- En base a ello, identificaremos como unos de sus principales procesos, “Capacitación”, proceso que manejará una serie de datos tales como los siguientes:
  - Identificador: obligatorio, número interno de la capacitación manejado por la empresa.
  - RUT cliente: obligatorio, tipo texto largo máximo 15 caracteres.
  - Día: texto, día de la semana.
  - Hora: texto, largo máximo 5. Debe tener formato HH:MM.
  - Lugar: obligatorio, máximo 50 caracteres.
  - Duración: obligatorio, número; el valor representa minutos.
  - Cantidad de asistentes: número.

<img src="./img/tabla_capacitacion_EER_Diagram.jpg" alt="" style="width: 30%;">

**<h3>:orange_book: Requerimientos:</h3>**

- En base a lo anterior, realice las siguientes operaciones:
    - Cree una base de datos que estará asociada al proyecto que realizará a lo largo de esta unidad.
    - Acceda a la base de datos a través de MySQL.
    - Cree la tabla Capacitación; use tipos de dato number o varchar2 según sea el caso. Cuide asimismo el largo máximo permitido de los campos y los campos que admiten valores nulos.
    - Ingrese manualmente a la tabla a lo menos 10 registros.
    - Realice las siguientes consultas sobre la tabla:
        1. Una consulta que obtenga todos los registros de la tabla sin filtro alguno, mostrando las columnas identificador, hora, día y rut de cliente (en ese orden).
        2. Una consulta que obtenga todas las capacitaciones que duran una hora, y que tuvieron más de 30 asistentes. Debe desplegar todas las columnas sin un orden solicitado.
        3. Una consulta que obtenga las capacitaciones realizadas por el cliente de RUT 1-9 o 2-7, y que el lugar es “La Florida”. Despliegue todas las columnas en el orden contrario a su definición original.
        4. Una consulta que obtenga todas las capacitaciones que han durado más de media hora, pero menos de una hora y media, o bien que sus asistentes sean menos que 10 personas. Se pide mostrar el identificador de una tabla, y los campos indicados en la consulta.
        5. Una consulta que obtenga las capacitaciones de los lunes, miércoles y viernes, que tengan más de 50 asistentes y que hayan durado menos de media hora. Debe desplegar los campos que estime prudente.

**<h3>:green_book: Texto para creación y modificaciones de tabla:</h3>**

1. Código para crear la tabla `capacitacion`:

```sql 
CREATE TABLE capacitacion (
	id_capacitacion INT NOT NULL PRIMARY KEY,             	 			
    -- Use CHECK para determinar contenido, obligar al guion, que la k pueda ser mayuscula o minuscula. Antes del guion entre 7 y 8 numeros y despues del guion solo 1
    rut_cliente VARCHAR(15) NOT NULL CHECK (rut_cliente REGEXP '^[1-9]{7,8}-[1-9kK]{1}$'),
    dia VARCHAR(10) NOT NULL,
    hora CHAR(5) NOT NULL CHECK (hora REGEXP '^[0-2][0-9]:[0-5][0-9]'),
    lugar VARCHAR(50) NOT NULL,
    duracion INT NOT NULL,
    cantidad_asistentes INT NOT NULL
    );
```
<img src="./img/tabla_ventas_EER_Diagram.jpg" alt="" style="width: 30%;">
<img src="./img/crear_tabla_capacitacion.jpg" alt="" style="width: 50%;">

2. Datos de 10 registros ingresados manualmente a la tabla `capacitacion`. En dos ocaciones hice modificaciones a los datos para poder cumplir con los requerimientos solicitados:

```sql
INSERT INTO capacitacion (id_capacitacion, rut_cliente, dia, hora, lugar, duracion, cantidad_asistentes) VALUES
(1, '12345678-5', 'Lunes', '09:00', 'La Florida', 120, 25),
(2, '23456789-4', 'Martes', '10:30', 'Puente Alto', 90, 18),
(3, '14567891-K', 'Miércoles', '14:00', 'Santiago Centro', 60, 30),
(4, '4578912-7', 'Jueves', '15:15', 'Ñuñoa', 75, 20),
(5, '5789123-9', 'Viernes', '08:45', 'Las Condes', 150, 22),
(6, '6789134-3', 'Lunes', '16:00', 'Maipú', 110, 15),
(7, '17891235-9', 'Martes', '13:30', 'Providencia', 95, 28),
(8, '19123456-6', 'Jueves', '11:00', 'San Miguel', 100, 17),
(9, '21234567-1', 'Viernes', '17:20', 'La Reina', 80, 19),
(10, '8765432-K', 'Miércoles', '12:45', 'Peñalolén', 140, 21);
``` 
<img src="./img/cargando_datos_tabla.jpg" alt="" style="width: 50%;">

- Modificación para realizar la consulta 3, ya que los campos estaban vacíos::
```sql
    UPDATE capacitacion
    SET lugar = 'La Florida'
    WHERE id_capacitacion IN (4, 5, 9);
```
<img src="./img/cambiando_valores_para_ejecutar_consulta3.jpg" alt="" style="width: 50%;">

- Modificación para realizar la consulta 5, ya que los campos estaban vacíos:
```sql
    UPDATE capacitacion
    SET dia = 'Lunes', cantidad_asistentes = 60, duracion = 25
    WHERE id_capacitacion = 2;

    UPDATE capacitacion
    SET dia = 'Miércoles', cantidad_asistentes = 55, duracion = 20
    WHERE id_capacitacion = 4;

    UPDATE capacitacion
    SET dia = 'Viernes', cantidad_asistentes = 70, duracion = 15
    WHERE id_capacitacion = 7;

    UPDATE capacitacion
    SET dia = 'Lunes', cantidad_asistentes = 80, duracion = 10
    WHERE id_capacitacion = 10;
```
<img src="./img/cambiando_valores_para_ejecutar_consulta5.jpg" alt="" style="width: 50%;">

**<h3>:green_book: Texto para consultas:</h3>**

1. Consulta registros mostrando las columnas identificador, hora, día y rut de cliente (en ese orden):

```sql
    SELECT id_capacitacion, hora, dia, rut_cliente 
    FROM capacitacion;
```
<img src="./img/consulta_registros_limitando_columnas.jpg" alt="" style="width: 50%;">


2. Consulta registros capacitaciones que duran una hora, y que tuvieron más de 30 asistentes:

```sql
    SELECT *
    FROM capacitacion
    WHERE duracion = 60
      AND cantidad_asistentes >= 30;
```
<img src="./img/consulta_registros_duracion60_asistentes30.jpg" alt="" style="width: 50%;">


3. Consulta registros clientes RUT 1-9 o 2-7, y que el lugar es “La Florida”, dado el formato del RUT modifique la consulta dejando el primer digito con ubicación en cualquier punto antes del guion:

```sql
    SELECT cantidad_asistentes, duracion, lugar, hora, dia, rut_cliente, id_capacitacion
    FROM capacitacion
    WHERE (rut_cliente LIKE '%1%-9' OR rut_cliente LIKE '%2%-7')
      AND lugar = 'La Florida';
```
<img src="./img/consulta_rut_1-9_2-7_la_florida.jpg" alt="" style="width: 50%;">


4. Consulta registros capacitaciones que han durado más de media hora, pero menos de una hora y media, o bien que sus asistentes sean menos que 10 personas:

```sql
    SELECT id_capacitacion, duracion, cantidad_asistentes
    FROM capacitacion
    WHERE (duracion > 30 AND duracion < 90)
       OR cantidad_asistentes < 10;
```
<img src="./img/consulta_registros_duracion30-90_asistentes10.jpg" alt="" style="width: 50%;">

5. Consulta registros con capacitaciones de los lunes, miércoles y viernes, que tengan más de 50 asistentes y que hayan durado menos de media hora:

```sql
    SELECT id_capacitacion, dia, cantidad_asistentes, duracion
    FROM capacitacion
    WHERE dia IN ('Lunes', 'Miércoles', 'Viernes')
      AND cantidad_asistentes > 50
      AND duracion < 30;
```
<img src="./img/consulta_registros_duracion30_asistentes50.jpg" alt="" style="width: 50%;">


**<h3>📁 Estructura del Proyecto:</h3>**

```
📁 ./   
├── README.md  
└── 📁img/  
    ├── cambiando_valores_para_ejecutar_consulta3.jpg  
    ├── cambiando_valores_para_ejecutar_consulta5.jpg  
    ├── cargando_datos_tabla.jpg
    ├── consulta_registros_duracion30_asistentes50.jpg
    ├── consulta_registros_duracion30-90_asistentes10.jpg
    ├── consulta_registros_duracion60_asistentes30.jpg
    ├── consulta_registros_limitando_columnas.jpg
    ├── consulta_rut_1-9_2-7_la_florida.jpg
    ├── crear_tabla_capacitacion.jpg
    └── tabla_capacitacion_EER_Diagram.jpg  
└── 📁mysql/  
    ├── cambiando_valores_para_ejecutar_consulta3.sql 
    ├── cambiando_valores_para_ejecutar_consulta5.sql  
    ├── cargar_datos_capacitacion.sql
    ├── consulta_registros_duracion30_asistentes50.sql
    ├── consulta_registros_duracion30-90_asistentes10.sql
    ├── consulta_registros_duracion60_asistentes30.sql
    ├── consulta_registros_limitando_columnas.sql
    ├── consulta_rut_1-9_2-7_la_florida.sql
    ├── crear_tabla_capacitacion.sql
    └── tabla_capacitacion_EER_Diagram.sql
```
