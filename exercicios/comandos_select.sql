-- 1.Listar todos os dados de todas as pessoas cadastradas.


select * from agendamento , especialidade, medico, medico_especialidade, paciente, pessoa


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


select a.dt_consulta , a.valor_consulta  from agendamento a 


-- 7.Listar nome, cpf e e-mail dos pacientes que não possuem plano de saúde.


select a.dt_consulta , 
'R$ ' || round(a.valor_consulta * 0.95, 2) as desconto_valor_consulta
from agendamento a 


-- 8.Listar os dados dos agendamentos registrados para o mesmo o mês da consulta.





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


select p2.cpf, p2.nome, p2.email, p2.data_nasc
from paciente p
join pessoa p2 on p.cpf = p2.cpf
order by p2.data_nasc;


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


select pe.nome , pe.email 
from paciente pa 
join pessoa pe on pe.cpf = pa.cpf 
join agendamento a on a.codigo_paciente = pa.codigo
where extract(month from a.dt_consulta) = extract(month from pe.data_nasc)
and extract(day from a.dt_consulta) = extract(day from pe.data_nasc)


-- 17.Listar o nome, e-mail, cpf dos médicos e as suas respectivas especialidades.


select p.cpf , p.nome , p.email , e.descricao 
from medico m 
join pessoa p on m.cpf = p.cpf 
join medico_especialidade me on m.crm = me.crm
join especialidade e on me.id_especialidade = e.id 


-- 18.Listar a quantidade de consultas para cada médico.


select m.crm, count(*) as total
from agendamento a 
join medico m on m.crm = a.crm 
group by m.crm 