/*
	A la hora de importar los archivos seguir el siguiente procedimiento:

	1. Hacer click derecho sobre la tabla que queremos importar los datos.
	2. Seleccionar "Import/Export Data".
	3. En la pestaña general, mantener el formato CSV y la codificacion UTF8
	4. En la pestaña options, configurar los siguientes parametros:
		Header: YES
		Delimiter: ,
		Quote: "
		Escape: "
		NULL Strings: vacio
	5. Presionar OK para importar el archivo.
	6. Repetir el procedimiento con todas las tablas a importar
*/


---- VERIFICACION QUE LAS TABLAS SE CARGARON CORRECTAMENTE ---


--- TABLA ALMACENES ---
SELECT * FROM supplychain.almacenes;


--- TABLA INVENTARIO ---
SELECT * FROM supplychain.inventario LIMIT 10;


--- TABLA ORDENES DE COMPRA ---
SELECT * FROM supplychain.ordenes_compra LIMIT 10;


--- TABLA PEDIDOS ---
SELECT * FROM supplychain.pedidos LIMIT 10;


--- TABLA PRODUCTOS ---
SELECT * FROM supplychain.productos LIMIT 10;


--- TABLA PROVEEDORES ---
SELECT * FROM supplychain.proveedores;


--- TABLA TRANSPORTISTAS ---
SELECT * FROM supplychain.transportistas;

