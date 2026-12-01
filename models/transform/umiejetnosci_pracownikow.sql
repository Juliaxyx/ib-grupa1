select
    t.`_id`,
    x.nazwa,
    x.wartosc
from {{ source('raw_mongo', 'raw_pracownicy') }} as t,
    unnest([
        struct('Java' as nazwa, t.Doswiadczenie.Java as wartosc),
        struct('C++' as nazwa, t.Doswiadczenie.`C++` as wartosc),
        struct('MongoDB' as nazwa, t.Doswiadczenie.MongoDB as wartosc),
        struct('C#' as nazwa, t.Doswiadczenie.`C#` as wartosc),
        struct('Python' as nazwa, t.Doswiadczenie.Python as wartosc),
        struct('Angular' as nazwa, t.Doswiadczenie.Angular as wartosc),
        struct('Elixir' as nazwa, t.Doswiadczenie.Elixir as wartosc),
        struct('Robot' as nazwa, t.Doswiadczenie.Robot as wartosc),
        struct('Selenium' as nazwa, t.Doswiadczenie.Selenium as wartosc),
        struct('SapERP' as nazwa, t.Doswiadczenie.SapERP as wartosc)
    ]) as x
where x.wartosc is not null