select *
from {{ source("lab3", "wypozyczenia") }}
qualify row_number() over (partition by wypozyczenieid order by updated_at desc) = 1