CREATE SCHEMA supplychain;

SELECT schema_name
FROM information_schema.schemata;

/*
Las claves primarias y foraneas se agregaran luego de la limpieza debido a que hay valores duplicados. En caso
de agregarlas ahora postgreSQL va a rechazar la importación al encontrar identificadores duplicados.
*/

--- CREACION TABLA PROVEEDORES ---

CREATE TABLE supplychain.proveedores (
	proveedor_id INTEGER,
	nombre VARCHAR(125),
	pais VARCHAR (125),
	plazo_prometido_dias INTEGER
);

--- CREACION TABLA TRANSPORTISTAS ---

CREATE TABLE supplychain.transportistas (
	transportista_id INTEGER,
	nombre VARCHAR(125),
	modalidad VARCHAR(125)
);

--- CREACION TABLA PRODUCTOS ---

CREATE TABLE supplychain.productos (
	producto_id INTEGER,
	nombre VARCHAR(125),
	categoria VARCHAR(125),
	costo_unitario DECIMAL(10,2),
	precio_unitario DECIMAL(10,2)
);

---  CREACION TABLA ALMACENES ---

CREATE TABLE supplychain.almacenes (
	almacen_id INTEGER,
	nombre VARCHAR(125),
	capacidad_unidades INTEGER
);

--- CREACION TABLA ORDENES_COMPRA ---

CREATE TABLE supplychain.ordenes_compra (
	oc_id INTEGER,
	proveedor_id INTEGER,
	producto_id INTEGER,
	almacen_id INTEGER,
	fecha_orden DATE,
	fecha_prometida DATE,
	fecha_recepcion DATE,
	cantidad_pedida INTEGER,
	cantidad_recibida INTEGER
);

--- CREACION TABLA PEDIDOS ---

CREATE TABLE supplychain.pedidos (
	pedido_id INTEGER,
	fecha_pedido DATE,
	producto_id INTEGER,
	almacen_id INTEGER,
	transportista_id INTEGER,
	cantidad_pedida INTEGER,
	cantidad_entregada INTEGER,
	fecha_prometida DATE,
	fecha_entrega DATE,
	costo_envio DECIMAL(10,2),
	estado VARCHAR(125)
);

--- CREACION TABLA INVENTARIO ---

CREATE TABLE supplychain.inventario (
    fecha_corte DATE,
    producto_id INT,
    almacen_id INT,
    stock_unidades INT,
    stock_minimo INT
);


