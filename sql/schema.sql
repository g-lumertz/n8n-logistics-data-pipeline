-- Criação das tabelas de cadastro
CREATE TABLE IF NOT EXISTS clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    segmento VARCHAR(50),
    moeda_principal VARCHAR(3) NOT NULL,
    cidade VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS rotas (
    codigo VARCHAR(20) PRIMARY KEY,
    origem VARCHAR(100),
    destino VARCHAR(100),
    distancia_km DECIMAL,
    valor_frete_usd DECIMAL NOT NULL,
    cliente_id INT REFERENCES clientes(id)
);

-- Tabela para armazenar a camada Raw (Cotações)
CREATE TABLE IF NOT EXISTS cotacoes (
    id SERIAL PRIMARY KEY,
    moeda_base VARCHAR(3) NOT NULL,
    moeda_destino VARCHAR(3) NOT NULL,
    taxa DECIMAL NOT NULL,
    data_cotacao DATE NOT NULL,
    capturado_em TIMESTAMP DEFAULT NOW(),
    CONSTRAINT unique_cotacao UNIQUE (moeda_base, moeda_destino, data_cotacao)
);

-- Tabela para armazenar a camada Gold (Fretes Calculados)
CREATE TABLE IF NOT EXISTS fretes_convertidos (
    id SERIAL PRIMARY KEY,
    rota_codigo VARCHAR(20) REFERENCES rotas(codigo),
    cliente_nome VARCHAR(100),
    moeda_cliente VARCHAR(3),
    valor_frete_usd DECIMAL,
    taxa_aplicada DECIMAL,
    valor_frete_local DECIMAL,
    data_cotacao DATE,
    calculado_em TIMESTAMP DEFAULT NOW(),
    CONSTRAINT unique_frete_diario UNIQUE (rota_codigo, data_cotacao)
);