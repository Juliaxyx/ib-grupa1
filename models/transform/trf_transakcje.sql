SELECT
    transakcja_id,
    pracownik_id,
    CAST(data_transakcji AS DATE) AS data_transakcji,
    projekt,
    typ_transakcji,
    CAST(godziny AS FLOAT64) AS godziny,
    CAST(stawka_godzinowa AS FLOAT64) AS stawka_godzinowa,
    CAST(kwota AS FLOAT64) AS kwota,
    waluta
FROM {{ source('raw_parquet', 'raw_transakcje') }}