

  create or replace view `ggqqnfx-mcd-mged-kafka`.`pdw_raw`.`counter`
  OPTIONS()
  as with data_counter as (

    select 
        job_title_cd as job_code,
        count(job_title_cd) as numbers
        from `ggqqnfx-mcd-mged-kafka`.`pdw_raw`.`users`
        group by job_title_cd
)

select * from data_counter;

