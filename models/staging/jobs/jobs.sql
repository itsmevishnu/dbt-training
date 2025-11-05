with jobs as 
(
    select job_title_cd, job_group, 
    from {{ source("job_dim", "job_dimension") }}
)

select * from jobs