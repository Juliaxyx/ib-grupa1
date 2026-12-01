{{ config(materialized='table') }}

SELECT
    p._id,
    p.Imie,
    p.Nazwisko,
    ROUND(COALESCE(SUM(t.godziny), 0)) AS suma_godzin
FROM {{ ref('pracownicy') }} p
LEFT JOIN {{ ref('trf_transakcje') }} t
    ON p._id = t.pracownik_id
GROUP BY
    p._id,
    p.Imie,
    p.Nazwisko