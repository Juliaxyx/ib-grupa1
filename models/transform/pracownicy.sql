select
    t.`_id`,
    t.Imie,
    t.Nazwisko,
    t.Staz,
    t.Miasto,
    t.Stanowisko,
    t.Pensja
from {{ source('raw_mongo', 'raw_pracownicy') }} as t