CREATE KEYSPACE logitrack_iot WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE logitrack_iot;

CREATE TABLE veiculos (veiculo_id text PRIMARY KEY, placa text, modelo text, rota text, temperatura double, velocidade double, latitude double, longitude double, combustivel double, sensores set<text>, ultima_atualizacao timestamp);

CREATE TABLE telemetria (veiculo_id text, data_hora timestamp, temperatura double, velocidade double, latitude double, longitude double, combustivel double, PRIMARY KEY (veiculo_id, data_hora)) WITH CLUSTERING ORDER BY (data_hora DESC);

CREATE TABLE alertas (veiculo_id text, alerta_id timeuuid, tipo text, descricao text, gravidade text, PRIMARY KEY (veiculo_id, alerta_id)) WITH CLUSTERING ORDER BY (alerta_id DESC);

DESCRIBE KEYSPACE logitrack_iot;

DESCRIBE TABLES;
INSERT INTO veiculos (veiculo_id, placa, modelo, rota, temperatura, velocidade, latitude, longitude, combustivel, sensores, ultima_atualizacao) VALUES ('V001', 'ABC1D23', 'Volvo FH 540', 'Chapeco - Curitiba', 4.5, 80, -26.18, -50.39, 75, {'gps', 'termometro', 'velocimetro', 'combustivel'}, '2026-12-07T09:00:00Z');

INSERT INTO veiculos (veiculo_id, placa, modelo, rota, temperatura, velocidade, latitude, longitude, combustivel, sensores, ultima_atualizacao) VALUES ('V002', 'DEF4G56', 'Scania R450', 'Chapeco - Sao Paulo', -18.0, 85, -25.42, -49.27, 60, {'gps', 'termometro', 'velocimetro', 'combustivel'}, '2026-12-07T10:00:00Z');

INSERT INTO veiculos (veiculo_id, placa, modelo, rota, temperatura, velocidade, latitude, longitude, combustivel, sensores, ultima_atualizacao) VALUES ('V003', 'HIJ7K89', 'Mercedes-Benz Actros', 'Curitiba - Florianopolis', 9.2, 70, -26.30, -48.84, 55, {'gps', 'termometro', 'velocimetro', 'combustivel'}, '2026-12-07T11:00:00Z');

INSERT INTO veiculos (veiculo_id, placa, modelo, rota, temperatura, velocidade, latitude, longitude, combustivel, sensores, ultima_atualizacao) VALUES ('V004', 'LMN1O23', 'DAF XF 480', 'Chapeco - Porto Alegre', -15.5, 75, -27.63, -52.27, 18, {'gps', 'termometro', 'velocimetro', 'combustivel'}, '2026-12-07T12:00:00Z');

INSERT INTO veiculos (veiculo_id, placa, modelo, rota, temperatura, velocidade, latitude, longitude, combustivel, sensores, ultima_atualizacao) VALUES ('V005', 'PQR4S56', 'Iveco S-Way', 'Sao Paulo - Rio de Janeiro', -17.0, 95, -23.02, -45.55, 90, {'gps', 'termometro', 'velocimetro', 'combustivel'}, '2026-12-07T13:00:00Z');

SELECT * FROM veiculos;

SELECT COUNT(*) FROM veiculos;

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V001', '2026-12-07T06:00:00Z', 3.5, 65, -27.10, -52.61, 95);

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V001', '2026-12-07T07:00:00Z', 4.0, 72, -26.87, -52.40, 88);

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V001', '2026-12-07T08:00:00Z', 4.2, 78, -26.77, -51.01, 82);

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V001', '2026-12-07T09:00:00Z', 4.5, 80, -26.18, -50.39, 75);

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V002', '2026-12-07T07:30:00Z', -19.0, 75, -26.77, -51.01, 80);

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V002', '2026-12-07T10:00:00Z', -18.0, 85, -25.42, -49.27, 60);

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V003', '2026-12-07T10:15:00Z', 6.2, 65, -25.87, -48.95, 65);

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V003', '2026-12-07T11:00:00Z', 9.2, 70, -26.30, -48.84, 55);

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V004', '2026-12-07T10:30:00Z', -16.0, 80, -27.10, -52.61, 30);

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V004', '2026-12-07T12:00:00Z', -15.5, 75, -27.63, -52.27, 18);

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V005', '2026-12-07T12:15:00Z', -18.0, 80, -23.45, -46.08, 98);

INSERT INTO telemetria (veiculo_id, data_hora, temperatura, velocidade, latitude, longitude, combustivel) VALUES ('V005', '2026-12-07T13:00:00Z', -17.0, 95, -23.02, -45.55, 90);

SELECT * FROM telemetria;

SELECT COUNT(*) FROM telemetria;

INSERT INTO alertas (veiculo_id, alerta_id, tipo, descricao, gravidade) VALUES ('V003', now(), 'Temperatura elevada', 'Temperatura do bau acima do limite configurado', 'Alta') USING TTL 86400;

INSERT INTO alertas (veiculo_id, alerta_id, tipo, descricao, gravidade) VALUES ('V004', now(), 'Combustivel baixo', 'Nivel de combustivel abaixo de 20%', 'Media') USING TTL 86400;

INSERT INTO alertas (veiculo_id, alerta_id, tipo, descricao, gravidade) VALUES ('V005', now(), 'Excesso de velocidade', 'Velocidade acima do limite operacional de 90 km/h', 'Media') USING TTL 86400;

SELECT * FROM alertas;

SELECT COUNT(*) FROM alertas;

SELECT * FROM veiculos WHERE veiculo_id = 'V001';

SELECT * FROM veiculos WHERE veiculo_id = 'V002';

SELECT * FROM telemetria WHERE veiculo_id = 'V001' AND data_hora >= '2026-12-07T07:00:00Z' AND data_hora <= '2026-12-07T09:00:00Z';

INSERT INTO logitrack_iot.alertas (veiculo_id, alerta_id, tipo, descricao, gravidade) VALUES ('V001', now(), 'Temperatura Crítica', 'Temperatura do bau acima do limite critico', 'Critica') USING TTL 90;

SELECT veiculo_id, alerta_id, tipo, descricao, gravidade, TTL(tipo) AS segundos_restantes FROM logitrack_iot.alertas WHERE veiculo_id = 'V001';

SELECT veiculo_id, alerta_id, tipo, descricao, gravidade, TTL(tipo) AS segundos_restantes FROM logitrack_iot.alertas WHERE veiculo_id = 'V001';

INSERT INTO logitrack_iot.veiculos JSON '{"veiculo_id":"V006","placa":"XYZ1A23","modelo":"Volvo FH 460","rota":"Chapeco - Joinville","temperatura":4.8,"velocidade":75,"latitude":-27.10,"longitude":-52.61,"combustivel":85,"sensores":["gps","termometro","velocimetro","combustivel","umidade"],"ultima_atualizacao":"2026-12-07T14:00:00Z"}';

SELECT * FROM logitrack_iot.veiculos WHERE veiculo_id = 'V006';

SELECT veiculo_id, sensores FROM logitrack_iot.veiculos WHERE veiculo_id = 'V006';

SELECT veiculo_id, rota, sensores FROM logitrack_iot.veiculos WHERE veiculo_id = 'V001';

UPDATE logitrack_iot.veiculos SET rota = 'Chapeco - Florianopolis', sensores = sensores + {'umidade'} WHERE veiculo_id = 'V001';

SELECT veiculo_id, rota, sensores FROM logitrack_iot.veiculos WHERE veiculo_id = 'V001';

SELECT * FROM logitrack_iot.telemetria WHERE veiculo_id = 'V001' AND data_hora = '2026-12-07T06:00:00Z';

DELETE FROM logitrack_iot.telemetria WHERE veiculo_id = 'V001' AND data_hora = '2026-12-07T06:00:00Z';

SELECT * FROM logitrack_iot.telemetria WHERE veiculo_id = 'V001' AND data_hora = '2026-12-07T06:00:00Z';

SELECT * FROM logitrack_iot.telemetria WHERE veiculo_id = 'V001';

SELECT * FROM logitrack_iot.veiculos WHERE velocidade > 80;

SELECT * FROM logitrack_iot.veiculos WHERE velocidade > 80 ALLOW FILTERING;

