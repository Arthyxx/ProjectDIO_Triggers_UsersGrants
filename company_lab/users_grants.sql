-- usuarios e permissões de acessos as views
use company_lab;

-- Criando permissões
create role if not exists role_gerente;
create role if not exists role_employee;

-- Dando previlegios as permissões
grant select on company_lab.employee to role_gerente;
grant select on company_lab.department to role_gerente;
grant select on company_lab.dept_locations to role_gerente;
grant select on company_lab.project to role_gerente;
grant select on company_lab.works_on to role_gerente;
grant select on company_lab.dependent to role_gerente;
grant select on company_lab.vw_emp_por_depto_local to role_gerente;
grant select on company_lab.vw_departamento_gerente to role_gerente;
grant select on company_lab.vw_proj_depto_gerente to role_gerente;
grant select on company_lab.vw_emp_dependentes_gerentes to role_gerente;

grant select on company_lab.vw_emp_por_depto_local to role_employee;
grant select on company_lab.vw_proj_qtd_empregados to role_employee;

-- Criando usuários
create user if not exists 'u_gerente'@'%' identified by 'SenhaForte!123';
create user if not exists 'u_employee'@'%' identified by 'SenhaForte!123';

-- Atribuindo permissões aos usuários
grant role_gerente to 'u_gerente'@'%';
grant role_employee to 'u_employee'@'%';

show grants for 'u_gerente'@'%';
show grants for 'u_employee'@'%';
