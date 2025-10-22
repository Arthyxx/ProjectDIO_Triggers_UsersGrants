-- triggers
use ecommerce_lab;

delimiter //

create trigger trg_before_delete_user
before delete on users
for each row
begin
	insert into users_audit (id, full_name, email, removed_at, reason)
    values (old.id, old.full_name, old.email, now(), 'user account deleted');
end;
//

delimiter ;

-- verificar registros atuais
select * from users;

-- deletar um usuário
delete from users where id = 1;

-- verifique se o registro foi copiado para users_audit
select * from users_audit;
drop trigger trg_before_update_collaborator_salary;
delimiter //

create trigger trg_before_update_collaborator_salary
before update on collaborators
for each row
begin
	if new.base_salary <> old.base_salary then
		insert into collaborators_audit (
			collaborator_id,
            action_col,
            old_salary,
            new_salary,
            action_at,
            note
        )
		values (
			old.id,
            'update_salary',
            old.base_salary,
            new.base_salary,
            now(),
            concat('ajuste salarial para ', new.full_name)
        );
	end if;
end;
//

delimiter ;

-- veja o estado atual
select * from collaborators;
select * from collaborators_audit;

-- faça uma atualização de salário
update collaborators
set base_salary = base_salary + 500
where full_name = 'Julia Freitas';

-- verifique o registro de auditoria
select * from collaborators_audit order by audit_id desc;

drop trigger trg_before_insert_collaborator;

delimiter //

create trigger trg_before_insert_collaborator
before insert on collaborators
for each row
begin
	insert into collaborators_audit (
		collaborator_id,
        action_col,
        old_salary,
        new_salary,
        action_at,
        note
    )
    values (
		new.id,
        'insert_new',
        null,
        new.base_salary,
        now(),
        concat('novo colaborador: ', new.full_name)
    );
end;
//

delimiter ;

insert into collaborators (full_name, role_col, base_salary, hired_at)
values ('Carla Mendes', 'designer', 4200.00, '2025-10-22');

select * from collaborators_audit order by audit_id desc;
