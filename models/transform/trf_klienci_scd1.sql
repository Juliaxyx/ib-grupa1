select *
from {{ source("lab3", "klienci") }}
qualify row_number() over (partition by klientid order by updated_at desc) = 1