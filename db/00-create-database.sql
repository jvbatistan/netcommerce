-- db/00-create-database.sql
-- Criação do banco NetCommerce

CREATE DATABASE netcommerce
  WITH
  OWNER = postgres
  ENCODING = 'UTF8'
  LC_COLLATE = 'pt_BR.UTF-8'
  LC_CTYPE = 'pt_BR.UTF-8'
  TEMPLATE = template0;
