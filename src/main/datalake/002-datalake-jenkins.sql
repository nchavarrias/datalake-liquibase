--liquibase formatted sql
--changeset datalake:002-jenkins
CREATE TABLE datalake.jenkins_pipeline_test (
  id BIGSERIAL PRIMARY KEY,
  created_at TIMESTAMP DEFAULT now()
);
