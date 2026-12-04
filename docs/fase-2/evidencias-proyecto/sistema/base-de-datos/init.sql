CREATE TABLE IF NOT EXISTS usuarios (
    id SERIAL PRIMARY KEY,
    rut VARCHAR(12) UNIQUE NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    embedding_facial BYTEA,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS contratos (
    id SERIAL PRIMARY KEY,
    usuario_id INT REFERENCES usuarios(id) ON DELETE RESTRICT,
    folio VARCHAR(50) UNIQUE,
    titulo VARCHAR(150) NOT NULL,
    hash_sha256 VARCHAR(64) NOT NULL,
    modalidad_firma VARCHAR(20) DEFAULT 'individual',
    estado VARCHAR(20) DEFAULT 'pendiente',
    firmado_en TIMESTAMP
);

CREATE TABLE IF NOT EXISTS co_firmantes (
    id SERIAL PRIMARY KEY,
    contrato_id INT NOT NULL REFERENCES contratos(id) ON DELETE CASCADE,
    rut VARCHAR(12) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    rol VARCHAR(50) NOT NULL,
    orden_firma INT DEFAULT 1,
    estado VARCHAR(20) DEFAULT 'pendiente',
    firmado_en TIMESTAMP
);

CREATE TABLE IF NOT EXISTS auditoria_eventos (
    id SERIAL PRIMARY KEY,
    contrato_id INT REFERENCES contratos(id) ON DELETE CASCADE,
    tipo_evento VARCHAR(50) NOT NULL,
    payload JSONB,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_contratos_hash ON contratos(hash_sha256);
CREATE INDEX IF NOT EXISTS idx_contratos_folio ON contratos(folio);