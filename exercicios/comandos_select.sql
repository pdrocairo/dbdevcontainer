-- 1.Listar todos os dados de todas as pessoas cadastradas.


select * from pessoa


-- 2.Listar nome, e-mail e data de nascimento das pessoas cadastradas.


select nome, email, data_nasc  from pessoa


-- 3.Listar nome, e-mail e data de nascimento da 3a à 8a pessoa cadastrada.


select p.nome, p.email , p.data_nasc  from pessoa p 
limit 6 offset 2


-- 4.Listar nome, e-mail e idade das pessoas cadastradas.


select p.nome, p.email, age(current_date, p.data_nasc) as idade from pessoa p 


-- 5.Listar a quantidade de agendamentos.


select count(*) from agendamento a 


-- 6.Listar a data/hora das consultas e os respectivos valores com desconto de 5%. Os valores devem ser precedidos com "R$". Por exemplo: R$ 150.00.


select dt_consulta,
       'R$ ' || round(valor_consulta * 0.95, 2) as valor_com_desconto
from agendamento


-- 7.Listar nome, cpf e e-mail dos pacientes que não possuem plano de saúde.


select nome, cpf, email
from pessoa
where cpf in (select cpf from paciente where plano_saude = false);


-- 8.Listar os dados dos agendamentos registrados para o mesmo o mês da consulta.


select *
from agendamento
where date_trunc('month', dt_agendamento) = date_trunc('month', dt_consulta);


-- 9.Listar cpf, nome e e-mail dos pacientes que não possuem telefone.


select pe.cpf , pe.nome , pe.email 
from paciente pa
join pessoa pe on pa.cpf  = pe.cpf where pe.telefone is null ;


-- 10.Listar a data das consultas cujo o valor está entre R$ 50.00 e R$ 100.00.


select a.dt_consulta 
from agendamento a 
where a.valor_consulta >= 50 and a.valor_consulta <= 100;



-- 11.Listar cpf, nome e e-mail dos pacientes que moram em "Natal".





-- 12.Listar cpf, nome, e-mail e data de nascimento dos pacientes ordenados pela data de nascimento.


select cpf, nome, email, data_nasc
from pessoa
where cpf in (select cpf from paciente)
order by data_nasc;	


-- 13.Listar a quantidade de pacientes que não possuem plano de saúde.


select count(*) from paciente p 
where p.plano_saude = false;


-- 14.Listar o maior e o menor valor das consultas agendadas para cada dia que contém consulta.


select MIN(a.valor_consulta ) as minimo,
	MAX(a.valor_consulta ) as maximo
from agendamento a ;


-- 15.Listar a média dos valores das consultas agendadas para o mês de Dezembro.


select round(sum(a.valor_consulta ) / count(a.valor_consulta ),2)
from agendamento a 
where extract(month from a.dt_consulta ) = 12;


-- 16.Listar nome e e-mail das pessoas que agendaram alguma consulta para o dia do seu aniversário.


select pe.nome, pe.email
from pessoa pe
where exists (
    select 1
    from agendamento a
    where a.codigo_paciente in (select pa.codigo from paciente pa where pa.cpf = pe.cpf)
      and extract(month from a.dt_consulta) = extract(month from pe.data_nasc)
      and extract(day   from a.dt_consulta) = extract(day   from pe.data_nasc)
);


-- 17.Listar o nome, e-mail, cpf dos médicos e as suas respectivas especialidades.


select
    (select m.cpf from medico m where m.crm = me.crm) as cpf,
    (select p.nome  from pessoa p where p.cpf = (select m.cpf from medico m where m.crm = me.crm)) as nome,
    (select p.email from pessoa p where p.cpf = (select m.cpf from medico m where m.crm = me.crm)) as email,
    (select e.descricao from especialidade e where e.id = me.id_especialidade) as especialidade
from medico_especialidade me;


-- 18.Listar a quantidade de consultas para cada médico.


select crm, count(*) as qtd_consultas
from agendamento
group by crm
order by qtd_consultas desc;