-- ==========================================================
-- Vista: vw_CuentasPrueba
-- Proposito: Cuentas de prueba (proveedores e internas) que se
--            excluyen de todas las vistas del dashboard.
--            Las tablas no se tocan: la carga diaria sigue igual.
-- Regla:     dominio del correo de proveedor o interno, o
--            AccountID puntual sin correo.
--            Un correo de Gmail con "prueba" NO entra: pueden
--            ser clientes reales (decision 14/12/2026).
-- Dataset: papajohnsec.papajohns_loyalty_ec
-- Se despliega antes que las demas (01..09 la usan).
-- ==========================================================
CREATE OR REPLACE VIEW `papajohnsec.papajohns_loyalty_ec.vw_CuentasPrueba` AS
SELECT
  A.AccountID,
  A.AccountNumber AS NumeroCuenta,
  CONCAT(IFNULL(A.FirstName, ''), ' ', IFNULL(A.LastName, '')) AS NombreCompleto,
  A.Email,
  CASE
    WHEN A.AccountID IN (1) THEN 'Cuenta interna Loymark Kenuu'
    ELSE CONCAT('Dominio de prueba: ', LOWER(TRIM(REGEXP_EXTRACT(A.Email, r'@([^@]+)$'))))
  END AS Motivo
FROM `papajohnsec.papajohns_loyalty_ec.Accounts` A
WHERE A.AccountID IN (1)  -- Loymark Kenuu (sin correo)
   OR LOWER(TRIM(REGEXP_EXTRACT(A.Email, r'@([^@]+)$'))) IN (
        'acklins.net',    -- proveedor de la app
        'restolabs.com',  -- proveedor (cuentas "test test")
        'loymark.com'     -- internas
      );
