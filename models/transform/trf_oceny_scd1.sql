select *
from {{ source("lab3", "oceny") }}
qualify row_number() over (partition by ocenaid order by updated_at desc) = 1