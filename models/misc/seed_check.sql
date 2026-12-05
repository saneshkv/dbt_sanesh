with cte_1 as(
    select
    *
    from
    {{ref('sanesh')}} 
),
cte_2 as(
    select
    *
    from
    {{ref('sanesh_2')}}

)
select cte_1.* from cte_1 
inner join
cte_2
on cte_1.id=cte_2.id