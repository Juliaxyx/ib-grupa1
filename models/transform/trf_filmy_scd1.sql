select *
from {{ source("lab3", "filmy") }}
qualify row_number() over (partition by filmid order by updated_at desc) = 1