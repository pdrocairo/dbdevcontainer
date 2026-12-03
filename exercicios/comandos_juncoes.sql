-- 1. Listar todos os dados de todas as pessoas cadastradas.
-- Objetivo: exibir todas as colunas da tabela pessoa (uma tabela só, não há junção).
select * from pessoa;


-- 2. Listar nome, e-mail e data de nascimento das pessoas cadastradas.
-- Objetivo: projetar apenas algumas colunas de pessoa.
select nome, email, data_nasc from pessoa;


-- 3. Listar nome, e-mail e data de nascimento da 3a à 8a pessoa cadastrada.
-- Objetivo: pular as 2 primeiras linhas e trazer as 6 seguintes.
select nome, email, data_nasc
from pessoa
limit 6 offset 2;


-- 4. Listar nome, e-mail e idade das pessoas cadastradas.
-- Objetivo: calcular a idade em anos a partir da data de nascimento.
select nome, email,
       extract(year from age(current_date, data_nasc)) as idade
from pessoa;


-- 5. Listar a quantidade de agendamentos.
-- Objetivo: contar as linhas da tabela agendamento.
select count(*) as qtd_agendamentos from agendamento;


-- 6. Listar a data/hora das consultas e os valores com desconto de 5%, precedidos de "R$".
-- Objetivo: aplicar desconto e concatenar o prefixo "R$".
select dt_consulta,
       'R$ ' || round(valor_consulta * 0.95, 2) as valor_com_desconto
from agendamento;


-- 7. Listar nome, cpf e e-mail dos pacientes que não possuem plano de saúde.
-- Objetivo: juntar paciente com pessoa e filtrar quem não tem plano.
select pe.nome, pe.cpf, pe.email
from paciente pa
inner join pessoa pe on pe.cpf = pa.cpf
where pa.plano_saude = false;


-- 8. Listar os dados dos agendamentos registrados para o mesmo mês da consulta.
-- Objetivo: comparar mês/ano do agendamento com mês/ano da consulta.
select *
from agendamento
where date_trunc('month', dt_agendamento) = date_trunc('month', dt_consulta);


-- 9. Listar cpf, nome e e-mail dos pacientes que não possuem telefone.
-- Objetivo: juntar paciente com pessoa e filtrar telefone nulo.
select pe.cpf, pe.nome, pe.email
from paciente pa
inner join pessoa pe on pe.cpf = pa.cpf
where pe.telefone is null;


-- 10. Listar a data das consultas cujo valor está entre R$ 50.00 e R$ 100.00.
-- Objetivo: filtrar por faixa de valor com BETWEEN.
select dt_consulta
from agendamento
where valor_consulta between 50 and 100;


-- 11. Listar cpf, nome e e-mail dos pacientes que moram em "Natal".
-- Objetivo: juntar paciente com pessoa e buscar "Natal" no endereço.
select pe.cpf, pe.nome, pe.email
from paciente pa
inner join pessoa pe on pe.cpf = pa.cpf
where pe.endereco ilike '%natal%';


-- 12. Listar cpf, nome, e-mail e data de nascimento dos pacientes ordenados pela data de nascimento.
-- Objetivo: juntar paciente com pessoa e ordenar pela data de nascimento.
select pe.cpf, pe.nome, pe.email, pe.data_nasc
from paciente pa
inner join pessoa pe on pe.cpf = pa.cpf
order by pe.data_nasc;


-- 13. Listar a quantidade de pacientes que não possuem plano de saúde.
-- Objetivo: contar pacientes com plano_saude = false.
select count(*) as qtd_sem_plano
from paciente
where plano_saude = false;


-- 14. Listar o maior e o menor valor das consultas para cada dia que contém consulta.
-- Objetivo: agrupar por dia e calcular MAX e MIN.
select dt_consulta::date as dia,
       max(valor_consulta) as maior_valor,
       min(valor_consulta) as menor_valor
from agendamento
group by dt_consulta::date
order by dia;


-- 15. Listar a média dos valores das consultas agendadas para o mês de Dezembro.
-- Objetivo: média (AVG) filtrando o mês 12.
select round(avg(valor_consulta), 2) as media_dezembro
from agendamento
where extract(month from dt_consulta) = 12;


-- 16. Listar nome e e-mail das pessoas que agendaram alguma consulta para o dia do seu aniversário.
-- Objetivo: juntar pessoa, paciente e agendamento e comparar dia/mês da consulta com o nascimento.
select distinct pe.nome, pe.email
from pessoa pe
inner join paciente pa    on pa.cpf = pe.cpf
inner join agendamento a  on a.codigo_paciente = pa.codigo
where extract(month from a.dt_consulta) = extract(month from pe.data_nasc)
  and extract(day   from a.dt_consulta) = extract(day   from pe.data_nasc);


-- 17. Listar o nome, e-mail, cpf dos médicos e as suas respectivas especialidades.
-- Objetivo: juntar médico, pessoa, medico_especialidade e especialidade.
select pe.nome, pe.email, pe.cpf, e.descricao as especialidade
from medico m
inner join pessoa pe               on pe.cpf = m.cpf
inner join medico_especialidade me on me.crm = m.crm
inner join especialidade e         on e.id = me.id_especialidade
order by pe.nome;


-- 18. Listar a quantidade de consultas para cada médico.
-- Objetivo: LEFT JOIN para incluir também médicos sem nenhuma consulta (contagem 0).
select m.crm, pe.nome, count(a.crm) as qtd_consultas
from medico m
inner join pessoa pe     on pe.cpf = m.cpf
left join agendamento a  on a.crm = m.crm
group by m.crm, pe.nome
order by qtd_consultas desc;