-- Создание таблицы company
CREATE TABLE company (
    id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    category_code VARCHAR(50),
    status VARCHAR(50),
    founded_at DATE,
    closed_at DATE,
    domain VARCHAR(255),
    network_username VARCHAR(255),
    country_code CHAR(2),
    investment_rounds INTEGER,
    funding_rounds INTEGER,
    funding_total NUMERIC,
    milestones INTEGER,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

-- Создание таблицы people
CREATE TABLE people (
    id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    company_id INTEGER REFERENCES company(id),
    network_username VARCHAR(255),
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

-- Создание таблицы fund
CREATE TABLE fund (
    id INTEGER PRIMARY KEY,
    name VARCHAR(255),
    founded_at DATE,
    domain VARCHAR(255),
    network_username VARCHAR(255),
    country_code CHAR(2),
    investment_rounds INTEGER,
    invested_companies INTEGER,
    milestones INTEGER,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

-- Создание таблицы funding_round
CREATE TABLE funding_round (
    id INTEGER PRIMARY KEY,
    company_id INTEGER REFERENCES company(id),
    funded_at DATE,
    funding_round_type VARCHAR(50),
    raised_amount NUMERIC,
    pre_money_valuation NUMERIC,
    participants INTEGER,
    is_first_round BOOLEAN,
    is_last_round BOOLEAN,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

-- Создание таблицы acquisition
CREATE TABLE acquisition (
    id INTEGER PRIMARY KEY,
    acquiring_company_id INTEGER REFERENCES company(id),
    acquired_company_id INTEGER REFERENCES company(id),
    term_code VARCHAR(20),
    price_amount NUMERIC,
    acquired_at DATE,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

-- Создание таблицы investment
CREATE TABLE investment (
    id INTEGER PRIMARY KEY,
    funding_round_id INTEGER REFERENCES funding_round(id),
    company_id INTEGER REFERENCES company(id),
    fund_id INTEGER REFERENCES fund(id),
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

-- Создание таблицы education
CREATE TABLE education (
    id INTEGER PRIMARY KEY,
    person_id INTEGER REFERENCES people(id),
    degree_type VARCHAR(10),
    instituition VARCHAR(255),
    graduated_at DATE,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);