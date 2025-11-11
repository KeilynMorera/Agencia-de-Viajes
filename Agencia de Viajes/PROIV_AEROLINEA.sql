CREATE DATABASE PROIV_AEROLINEA;
USE PROIV_AEROLINEA;

CREATE TABLE USUARIO (
    idusuario INT NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    fecha_cumpleanos DATE NOT NULL,
    telefono INT NOT NULL,
    isAdmin INT NOT NULL
);

CREATE TABLE AVION (
    id INT AUTO_INCREMENT PRIMARY KEY,
	codigoAvion NVARCHAR(150),
    modelo NVARCHAR(150),
    capPasajero INT,
    anioFabricacion INT,
    nomAerolinea NVARCHAR(150)
);

CREATE TABLE ASIENTOS (
    id INT AUTO_INCREMENT PRIMARY KEY,
	numAsiento INT,
    codigoAvion NVARCHAR(150),
    tipoClase NVARCHAR(50)
);
ALTER TABLE ASIENTOS
ADD COLUMN codigoAvion INT,
ADD FOREIGN KEY (codigoAvion) REFERENCES AVION(id);
ALTER TABLE ASIENTOS
ADD COLUMN precio INT;

CREATE TABLE ESTADOVUELO (
    id INT AUTO_INCREMENT PRIMARY KEY,
	nomEstado NVARCHAR(50),
    descripcion NVARCHAR(250)
);

CREATE TABLE VUELO (
    id INT AUTO_INCREMENT PRIMARY KEY,
	fechaSalida date,
    fechaRegreso date,
    horaSalida NVARCHAR(10),
    horaLlegada NVARCHAR(10),
    origenAeropuerto NVARCHAR(250),
    destinoAeropuerto NVARCHAR(250),
    nomAvion NVARCHAR(100),
    nomEstado NVARCHAR(50)
);

CREATE TABLE ORIGEN (
    id INT AUTO_INCREMENT PRIMARY KEY,
	codigoPais int,
    nomPais NVARCHAR(100),
    nomCiudad NVARCHAR(100),
    nomAeropuerto NVARCHAR(150)
);

CREATE TABLE DESTINO (
    id INT AUTO_INCREMENT PRIMARY KEY,
	codigoPais int,
    nomPais NVARCHAR(100),
    nomCiudad NVARCHAR(100),
    nomAeropuerto NVARCHAR(150)
);
ALTER TABLE DESTINO
ADD COLUMN linkImagen NVARCHAR(400);

CREATE TABLE RESERVARVUELO (
    id INT AUTO_INCREMENT PRIMARY KEY,
    opcionSeleccionada NVARCHAR(20),
    origen NVARCHAR(100),
    destino NVARCHAR(100),
    fechaIda date,
	fechaRegreso NVARCHAR(20),
	cantNinos int,
    cantAdultos int,
	cantAdultMayor int
);

CREATE TABLE PAGO (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nomTitular NVARCHAR(120),
    numTarjeta int,
    fechaVenvimiento NVARCHAR(10),
    cvv int,
    tipoPago NVARCHAR(25)
);

SELECT * FROM AVION;
SELECT * FROM ASIENTOS;
SELECT * FROM ESTADOVUELO;

SELECT * FROM VUELO;
SELECT * FROM ORIGEN;
SELECT * FROM DESTINO;

SELECT * FROM USUARIO;
SELECT * FROM RESERVARVUELO;
SELECT * FROM PAGO;

---------------------------------------------------

CREATE TABLE AVION (
    id INT AUTO_INCREMENT PRIMARY KEY,
	codigoAvion NVARCHAR(150),
    modelo NVARCHAR(150),
    capPasajero INT,
    anioFabricacion INT,
    nomAerolinea NVARCHAR(150)
);

CREATE TABLE ASIENTOS (
    id INT AUTO_INCREMENT PRIMARY KEY,
	numAsiento INT,
    codigoAvion NVARCHAR(150),
    tipoClase NVARCHAR(50)
);

ALTER TABLE VUELO
ADD COLUMN codigoAvionId INT,
ADD FOREIGN KEY (codigoAvionId) REFERENCES AVION(id);

CREATE TABLE ESTADOVUELO (
    id INT AUTO_INCREMENT PRIMARY KEY,
	nomEstado NVARCHAR(50),
    descripcion NVARCHAR(250)
);

CREATE TABLE VUELO (
    id INT AUTO_INCREMENT PRIMARY KEY,
	fechaSalida date,
    fechaRegreso date,
    horaSalida NVARCHAR(10),
    horaLlegada NVARCHAR(10),
    origenAeropuerto NVARCHAR(250),
    destinoAeropuerto NVARCHAR(250),
    nomAvion NVARCHAR(100),
    nomEstado NVARCHAR(50)
);

ALTER TABLE VUELO
ADD COLUMN precioVuelo NVARCHAR(50)

CREATE TABLE ORIGEN (
    id INT AUTO_INCREMENT PRIMARY KEY,
	codigoPais int,
    nomPais NVARCHAR(100),
    nomCiudad NVARCHAR(100),
    nomAeropuerto NVARCHAR(150)
);

CREATE TABLE DESTINO (
    id INT AUTO_INCREMENT PRIMARY KEY,
	codigoPais int,
    nomPais NVARCHAR(100),
    nomCiudad NVARCHAR(100),
    nomAeropuerto NVARCHAR(150)
);
ALTER TABLE DESTINO
ADD COLUMN linkImagen NVARCHAR(400);

ALTER TABLE ASIENTOS
ADD COLUMN precio INT;

CREATE TABLE USUARIO (
    idusuario INT NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    fecha_cumpleanos DATE NOT NULL,
    telefono INT NOT NULL,
    isAdmin INT NOT NULL
);

DROP TABLE usuario;

ALTER TABLE AVION
DROP COLUMN codigoAvionId;

CREATE TABLE RESERVARVUELO (
    id INT AUTO_INCREMENT PRIMARY KEY,
    opcionSeleccionada NVARCHAR(20),
    origen NVARCHAR(100),
    destino NVARCHAR(100),
    fechaIda date,
	fechaRegreso NVARCHAR(20),
	cantNinos int,
    cantAdultos int,
	cantAdultMayor int
);

CREATE TABLE RESERVAUSUARIO (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_reserva INT,
    id_vuelo INT,
    id_asiento INT,
    id_pago INT,
    FOREIGN KEY (id_usuario) REFERENCES USUARIO(idusuario), 
    FOREIGN KEY (id_reserva) REFERENCES RESERVARVUELO(id),
    FOREIGN KEY (id_vuelo) REFERENCES VUELO(id),
    FOREIGN KEY (id_asiento) REFERENCES ASIENTOS(id),
    FOREIGN KEY (id_pago) REFERENCES PAGO(id)
);

SELECT  
		RU.id_reserva, A.numAsiento, A.precio, RV.fechaIda, U.nombre
FROM RESERVAUSUARIO RU
JOIN USUARIO U ON RU.id_usuario = U.idusuario
JOIN RESERVARVUELO RV ON RU.id_reserva = RV.id
JOIN VUELO V ON RU.id_vuelo = V.id
JOIN ASIENTOS A ON RU.id_asiento = A.id
WHERE RU.id_usuario= 1;

CREATE INDEX idx_id_pago ON PAGO(id);


CREATE TABLE PAGO (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nomTitular NVARCHAR(120),
    numTarjeta int,
    fechaVenvimiento NVARCHAR(10),
   cvv INT,
    tipoPago NVARCHAR(25) -- Corrección en la definición de la columna "tipoPago"
);
ALTER TABLE PAGO MODIFY COLUMN CVV VARCHAR(50);



SELECT * FROM ASIENTOS INNER JOIN AVION ON ASIENTOS.codigoAvion = AVION.id WHERE AVION.id = 1;
SELECT *  FROM ASIENTOS
INNER JOIN AVION ON ASIENTOS.codigoAvion = 1;

SELECT VUELO.codigoAvionId FROM VUELO INNER JOIN AVION ON VUELO.codigoAvionId = AVION.id WHERE VUELO.id = 7;

SELECT * FROM USUARIO;
SELECT * FROM AVION;
SELECT * FROM ASIENTOS;
SELECT * FROM ESTADOVUELO;
SELECT * FROM VUELO;
SELECT * FROM PAGO;
SELECT * FROM RESERVAUSUARIO;
SHOW TABLES;
UPDATE RESERVAUSUARIO SET id_reserva = 2 WHERE id_usuario = 1;
INSERT INTO RESERVAUSUARIO (id_usuario) VALUES (1);
UPDATE RESERVAUSUARIO SET id_vuelo = 4 WHERE id_usuario = 1;
SHOW SCHEMAS;

DELETE FROM RESERVAUSUARIO WHERE id_usuario = 1;