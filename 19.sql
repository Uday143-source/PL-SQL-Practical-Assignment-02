select 
    p.project_id,
    p.project_name
from projects p
left join employee_projects ep on p.project_id = ep.project_id
where ep.project_id is null;
