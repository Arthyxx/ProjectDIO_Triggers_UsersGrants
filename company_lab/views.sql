use company_lab;

-- Número de empregados por departamento e localidade 
create view vw_emp_por_depto_local as
select
	d.dname as departamento,
    dl.dlocation as localidade,
    count(e.ssn) as qtd_empregados
from department d
join dept_locations dl on d.dnumber = dl.dnumber
left join employee e on e.dno = d.dnumber
group by d.dname, dl.dlocation
order by qtd_empregados desc;

select * from vw_emp_por_depto_local;

-- Lista de departamentos e seus gerentes 
create view vw_departamento_gerente as
select
	d.dname as departamento,
    d.dnumber as numero,
    concat(e.fname, ' ', e.lname) as gerente,
    e.ssn as id_gerente
from department d
join employee e on d.mgr_ssn = e.ssn
order by d.dname;

select * from vw_departamento_gerente;

-- Projetos com maior número de empregados (ex: por ordenação desc) 
create view vw_proj_qtd_empregados as
select
	p.pname as projeto,
    p.pnumber as numero_projeto,
    count(w.essn) as qtd_empregados
from project p
left join works_on w on p.pnumber = w.pno
group by p.pname, p.pnumber
order by qtd_empregados desc;

-- drop view vw_proj_qtd_empregado;
select * from vw_proj_qtd_empregados;

-- Lista de projetos, departamentos e gerentes 
create view vw_proj_depto_gerente as
select
	p.pname as projeto,
    p.pnumber as numero_projeto,
    d.dname as departamento,
    concat(e.fname, ' ', e.lname) as gerente
from project p
join department d on p.dnum = d.dnumber
join employee e on d.mgr_ssn = e.ssn
order by p.pname;

select * from vw_proj_depto_gerente;

-- Quais empregados possuem dependentes e se são gerentes 
create view vw_emp_dependentes_gerentes as
select
	concat(e.fname, ' ', e.lname) as empregado,
    case
		when dpt.mgr_ssn is not null then 'sim'
        else 'não'
	end as eh_gerente,
    case
		when dep.dependent_name is not null then 'sim'
        else 'não'
	end as tem_dependente
from employee e
left join department dpt on e.ssn = dpt.mgr_ssn
left join dependent dep on e.ssn = dep.essn
group by e.ssn
order by empregado;

select * from vw_emp_dependentes_gerentes;
