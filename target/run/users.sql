

  create or replace view `ggqqnfx-mcd-mged-kafka`.`pdw_raw`.`users`
  OPTIONS()
  as with job_table as 
(
    select job_title_cd, job_group, 
    from `ggqqnfx-mcd-mged-kafka`.`pdw_raw`.`job_dimension`
)

select * from job_table;

