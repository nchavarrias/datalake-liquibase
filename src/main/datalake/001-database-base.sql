--liquibase formatted sql
--changeset datalake:001-base

CREATE SCHEMA IF NOT EXISTS datalake;
CREATE TABLE IF NOT EXISTS datalake.healthcheck (
    id          BIGSERIAL PRIMARY KEY,
    description TEXT NOT NULL,
    created_at  TIMESTAMP NOT NULL DEFAULT now()
);
INSERT INTO datalake.healthcheck (description)
VALUES ('Initial datalake deployment');
