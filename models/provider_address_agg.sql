
with joined_data as (select a.id as provider_id, 
case when b.id is not null and b.street is not null and rank is not null then struct_pack(b.id,street,rank) end as address_data
from  {{ ref('providers')}} a left join {{ ref('addresses')}}  b on a.id=b.id)

select provider_id,list(address_data)  as addresses from joined_data group by provider_id