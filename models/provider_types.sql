with exploded as (select p.id as provider_id,trim(token) as degree_token from {{ ref('providers') }} p
    cross join unnest(string_split(regexp_replace(p.degrees, '\\s+', ''), ',')) as t(token)),
joined as (select e.provider_id, dt.ptui, dt.rank from exploded e join {{ ref('degree_types') }} dt on upper(e.degree_token) = upper(dt.degree)),
ranked as (select  provider_id, ptui, rank,row_number() over (partition by provider_id order by rank asc) as rn from joined)
select provider_id, ptui from ranked where rn = 1

