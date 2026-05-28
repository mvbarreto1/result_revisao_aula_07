-- EXERCICIOS DE JOIN 1

-- Mostre todas as notas fiscais juntamente com o nome do vendedor responsável 1. pela venda. a. Exiba apenas vendas que possuem vendedor associado.

SELECT 
    nota_fiscal.id,
    nota_fiscal.numero_nf,
    nota_fiscal.data_venda,
    pessoa_fisica.nome AS nome_vendedor
FROM vendas.nota_fiscal
INNER JOIN geral.pessoa_fisica ON pessoa_fisica.id = nota_fiscal.id_vendedor;

--. Liste todas as categorias e os produtos associados. a. Mostre inclusive produtos sem categoria cadastrada.

SELECT
    categoria.descricao AS nome_categoria,
    produto.nome AS nome_produto
FROM vendas.categoria
LEFT JOIN vendas.produto ON produto.id_categoria = categoria.id;

--Liste todos os cargos e todas as lotações existentes. a. A consulta deve mostrar inclusive cargos sem funcionários e funcionários sem cargo definido.

SELECT
    cargo.descricao AS nome_cargo,
    lotacao.id AS id_lotacao,
    lotacao.data_cadastro,
    lotacao.salario
FROM rh.cargo
FULL OUTER JOIN rh.lotacao ON lotacao.id_cargo = cargo.id;

-- Liste os produtos e suas respectivas categorias. a. Mostre apenas produtos que possuem categoria cadastrada.

SELECT
    produto.nome AS nome_produto,
    categoria.descricao AS nome_categoria
FROM vendas.produto
INNER JOIN vendas.categoria ON categoria.id = produto.id_categoria;

-- Liste todos os produtos e os itens de nota fiscal relacionados a eles. a. Mostre inclusive produtos que nunca foram vendidos.

SELECT
    produto.nome AS nome_produto,
    item_nota_fiscal.quantidade,
    item_nota_fiscal.valor_venda_real
FROM vendas.produto
LEFT JOIN vendas.item_nota_fiscal ON item_nota_fiscal.id_produto = produto.id;

-- EXERCICIOS DE JOIN 2

-- Liste todas as categorias e todos os produtos 1. cadastrados. a. A consulta deve exibir inclusive categorias sem produtose produtos sem categoria

SELECT
    categoria.descricao AS nome_categoria,
    produto.nome AS nome_produto
FROM vendas.categoria
FULL OUTER JOIN vendas.produto ON produto.id_categoria = categoria.id;

-- Liste todos os bairros e todos os endereços cadastrados.a. Mostre inclusive bairros sem endereços e endereços sem bairro associado.

SELECT
    bairro.descricao AS nome_bairro,
    endereco.rua,
    endereco.numero,
    endereco.cep
FROM geral.bairro
FULL OUTER JOIN geral.endereco ON endereco.id_bairro = bairro.id;

-- Liste todos os departamentos e os cargos associados a cada um. a. A consulta deve mostrar inclusive departamentos que ainda não possuem cargos vinculados.

SELECT
    departamento.descricao AS nome_departamento,
    cargo.descricao AS nome_cargo
FROM rh.departamento
LEFT JOIN rh.lotacao ON lotacao.id_departamento = departamento.id
LEFT JOIN rh.cargo ON cargo.id = lotacao.id_cargo;

--Liste todas as pessoas cadastradas e seus contatos. a. Mostre inclusive pessoas que não possuem contato cadastrado

SELECT
    pessoa_fisica.nome AS nome_pessoa,
    contato.valor AS contato,
    tipo_contato.descricao AS tipo_contato
FROM geral.pessoa_fisica
LEFT JOIN geral.contato ON contato.id_pessoa = pessoa_fisica.id
LEFT JOIN geral.tipo_contato ON tipo_contato.id = contato.id_tipo_contato;

-- Liste todas as lotações e os cargos relacionados. a. Mostre inclusive lotações que não possuem cargo associado.

SELECT
    lotacao.id AS id_lotacao,
    lotacao.data_cadastro,
    lotacao.salario,
    cargo.descricao AS nome_cargo
FROM rh.lotacao
LEFT JOIN rh.cargo ON cargo.id = lotacao.id_cargo;

-- EXERCICIOS DE JOIN 3 

-- Liste todos os contatos e os tipos de contato 1. correspondentes. a. Mostre inclusive contatos sem tipo definido.

SELECT
    contato.valor AS contato,
    contato.principal,
    tipo_contato.descricao AS tipo_contato
FROM geral.contato
LEFT JOIN geral.tipo_contato ON tipo_contato.id = contato.id_tipo_contato;

-- Liste todas as notas fiscais, o nome do vendedor e os itens vendidos. a. A consulta deve mostrar inclusive notas fiscais sem itens cadastrados.

SELECT
    nota_fiscal.numero_nf,
    nota_fiscal.data_venda,
    pessoa_fisica.nome AS nome_vendedor,
    produto.nome AS nome_produto,
    item_nota_fiscal.quantidade,
    item_nota_fiscal.valor_venda_real
FROM vendas.nota_fiscal
INNER JOIN geral.pessoa_fisica ON pessoa_fisica.id = nota_fiscal.id_vendedor
LEFT JOIN vendas.item_nota_fiscal ON item_nota_fiscal.id_nota_fiscal = nota_fiscal.id
LEFT JOIN vendas.produto ON produto.id = item_nota_fiscal.id_produto;

-- Liste todos os produtos, suas categorias e os itens vendidos em notas fiscais. a. A consulta deve mostrar inclusive produtos que nunca foram vendidos.

SELECT
    produto.nome AS nome_produto,
    categoria.descricao AS nome_categoria,
    item_nota_fiscal.quantidade,
    item_nota_fiscal.valor_venda_real
FROM vendas.produto
LEFT JOIN vendas.categoria ON categoria.id = produto.id_categoria
LEFT JOIN vendas.item_nota_fiscal ON item_nota_fiscal.id_produto = produto.id;

-- Liste o nome das pessoas físicas e o cargo que elas ocupam na empresa. a. Mostre apenas pessoas que realmente possuem cargo cadastrado.

SELECT
    pessoa_fisica.nome AS nome_pessoa,
    cargo.descricao AS nome_cargo
FROM geral.pessoa_fisica
INNER JOIN rh.funcionario ON funcionario.id_pessoa = pessoa_fisica.id
INNER JOIN rh.lotacao ON lotacao.id_funcionario = funcionario.id
INNER JOIN rh.cargo ON cargo.id = lotacao.id_cargo;

-- Liste todas as pessoas físicas, seus contatos e os endereços cadastrados. a. A consulta deve mostrar inclusive pessoas sem contato e sem endereço.

SELECT
    pessoa_fisica.nome AS nome_pessoa,
    contato.valor AS contato,
    tipo_contato.descricao AS tipo_contato,
    endereco.rua,
    endereco.numero,
    endereco.cep
FROM geral.pessoa_fisica
LEFT JOIN geral.contato ON contato.id_pessoa = pessoa_fisica.id
LEFT JOIN geral.tipo_contato ON tipo_contato.id = contato.id_tipo_contato
LEFT JOIN geral.endereco ON endereco.id_pessoa = pessoa_fisica.id;

-- EXERCICIOS DE WHERE 01

--Liste o nome dos funcionários e seus salários 1. de lotação. a. Mostre apenas funcionários que possuem lotação cadastrada e salário maior que 3000.

SELECT
    pessoa_fisica.nome AS nome_funcionario,
    lotacao.salario
FROM geral.pessoa_fisica
INNER JOIN rh.funcionario ON funcionario.id_pessoa = pessoa_fisica.id
INNER JOIN rh.lotacao ON lotacao.id_funcionario = funcionario.id
WHERE lotacao.salario > 3000;

-- Liste as pessoas físicas e seus contatos. a. Mostre apenas pessoas físicas que possuem contato cadastrado e cujo contato contenha .org.

SELECT
    pessoa_fisica.nome AS nome_pessoa,
    contato.valor AS contato
FROM geral.pessoa_fisica
INNER JOIN geral.contato ON contato.id_pessoa = pessoa_fisica.id
WHERE contato.valor LIKE '%.org%';

-- Liste os produtos e suas categorias.Mostre apenas produtos que possuem categoria cadastrada e pertencem às categorias 'LIVROS',
'DVDS' e 'GAMES'.

SELECT
    produto.nome AS nome_produto,
    categoria.descricao AS nome_categoria
FROM vendas.produto
INNER JOIN vendas.categoria ON categoria.id = produto.id_categoria
WHERE categoria.descricao IN ('LIVROS', 'DVDS', 'GAMES');

-- Liste os funcionários e seus salários de lotação. a. Mostre apenas funcionários com lotação cadastrada e salário entre 2000 e 5000.

SELECT
    pessoa_fisica.nome AS nome_funcionario,
    lotacao.salario
FROM geral.pessoa_fisica
INNER JOIN rh.funcionario ON funcionario.id_pessoa = pessoa_fisica.id
INNER JOIN rh.lotacao ON lotacao.id_funcionario = funcionario.id
WHERE lotacao.salario BETWEEN 2000 AND 5000;

--Liste os produtos e suas categorias. a. Mostre apenas produtos que possuem categoria cadastrada e valor de venda maior ou igual a 100.

SELECT
    produto.nome AS nome_produto,
    categoria.descricao AS nome_categoria,
    produto.valor_venda
FROM vendas.produto
INNER JOIN vendas.categoria ON categoria.id = produto.id_categoria
WHERE produto.valor_venda >= 100;

-- EXERCICIOS DE WHERE 02

--Liste todas as notas fiscais e suas formas 1. de pagamento.Mostre apenas notas fiscais com forma de pagamento 'Dinheiro', 'Cartão de crédito' ou 'Pagamentos pelo celular'

SELECT
    nota_fiscal.numero_nf,
    nota_fiscal.data_venda,
    forma_pagamento.descricao AS forma_pagamento
FROM vendas.nota_fiscal
INNER JOIN vendas.forma_pagamento ON forma_pagamento.id = nota_fiscal.id_forma_pagto
WHERE forma_pagamento.descricao IN ('Dinheiro', 'Cartão de crédito', 'Pagamentos pelo celular');

-- Liste todas as pessoas e seus contatos, inclusive pessoas sem contato. a. Mostre apenas os contatos que não são principais.

SELECT
    pessoa_fisica.nome AS nome_pessoa,
    contato.valor AS contato,
    contato.principal
FROM geral.pessoa_fisica
LEFT JOIN geral.contato ON contato.id_pessoa = pessoa_fisica.id
WHERE contato.principal = false
OR contato.principal IS NULL;

-- Liste as pessoas físicas e sua escolaridade. Mostre apenas funcionários que possuem escolaridade cadastrada e cujo nível de escolaridade seja Pós-graduação Completo.

SELECT
    pessoa_fisica.nome AS nome_pessoa,
    escolaridade.descricao AS escolaridade
FROM geral.pessoa_fisica
INNER JOIN rh.funcionario ON funcionario.id_pessoa = pessoa_fisica.id
INNER JOIN rh.escolaridade ON escolaridade.id = funcionario.id_escolaridade
WHERE escolaridade.descricao LIKE '%Completo%'
AND escolaridade.descricao LIKE '%Pós-graduação%';

-- Liste os produtos e suas categorias. a. Mostre apenas produtos com categoria cadastrada e valor de venda entre 50 e 200.

SELECT
    produto.nome AS nome_produto,
    categoria.descricao AS nome_categoria,
    produto.valor_venda
FROM vendas.produto
INNER JOIN vendas.categoria ON categoria.id = produto.id_categoria
WHERE produto.valor_venda BETWEEN 50 AND 200;

-- Liste os bairros e suas cidades. a. Mostre apenas bairros que possuem cidade cadastrada e cuja descrição contenha Centro.

SELECT
    bairro.descricao AS nome_bairro,
    cidade.descricao AS nome_cidade
FROM geral.bairro
INNER JOIN geral.cidade ON cidade.id = bairro.id_cidade
WHERE bairro.descricao LIKE '%Centro%';

-- EXERCICIOS DE WHERE 03

-- Liste as notas fiscais 1. e seus vendedores. Mostre apenas notas fiscais com vendedor cadastrado e data de venda entre '2015-01-01' e '2015-01-30'.

SELECT
    nota_fiscal.numero_nf,
    nota_fiscal.data_venda,
    pessoa_fisica.nome AS nome_vendedor
FROM vendas.nota_fiscal
INNER JOIN geral.pessoa_fisica ON pessoa_fisica.id = nota_fiscal.id_vendedor
WHERE nota_fiscal.data_venda BETWEEN '2015-01-01' AND '2015-01-30';

-- Liste os produtos e suas categorias. a. Mostre apenas produtos que possuem categoria cadastrada e cujo nome comece com a letra CAR.

SELECT
    produto.nome AS nome_produto,
    categoria.descricao AS nome_categoria
FROM vendas.produto
INNER JOIN vendas.categoria ON categoria.id = produto.id_categoria
WHERE produto.nome LIKE 'CAR%';

-- Liste os produtos e suas categorias.Mostre apenas produtos que possuem categoria cadastrada, valor de venda maior que 100 e valor de custo menor que 80.

SELECT
    produto.nome AS nome_produto,
    categoria.descricao AS nome_categoria,
    produto.valor_venda,
    produto.valor_custo
FROM vendas.produto
INNER JOIN vendas.categoria ON categoria.id = produto.id_categoria
WHERE produto.valor_venda > 100
AND produto.valor_custo < 80;

-- Liste todas as pessoas físicas e seus contatos, inclusive pessoas físicas sem contato. a. Mostre as pessoas cujo nome comece com 'MARIA' ou que tenham contato principal.

SELECT
    pessoa_fisica.nome AS nome_pessoa,
    contato.valor AS contato,
    contato.principal
FROM geral.pessoa_fisica
LEFT JOIN geral.contato ON contato.id_pessoa = pessoa_fisica.id
WHERE pessoa_fisica.nome LIKE 'MARIA%' OR contato.principal = true;

--Liste os funcionários, seus cargos e departamentos.Mostre apenas funcionários que possuem lotação cadastrada e que estejam no departamento'FINANCEIRO' ou no cargo 'ANALISTA DE DADOS'.

SELECT
    pessoa_fisica.nome AS nome_funcionario,
    cargo.descricao AS nome_cargo,
    departamento.descricao AS nome_departamento
FROM geral.pessoa_fisica
INNER JOIN rh.funcionario ON funcionario.id_pessoa = pessoa_fisica.id
INNER JOIN rh.lotacao ON lotacao.id_funcionario = funcionario.id
INNER JOIN rh.cargo ON cargo.id = lotacao.id_cargo
INNER JOIN rh.departamento ON departamento.id = lotacao.id_departamento
WHERE departamento.descricao = 'FINANCEIRO' OR cargo.descricao = 'ANALISTA DE DADOS';

-- EXERCICIOS GROUP BY 01

-- Liste cada categoria, o menor e o maior valor de venda 1. dos produtos. a. Mostre apenas categorias que possuem produtos cadastrados.

SELECT
    categoria.descricao AS nome_categoria,
    MIN(produto.valor_venda) AS menor_valor_venda,
    MAX(produto.valor_venda) AS maior_valor_venda
FROM vendas.categoria
INNER JOIN vendas.produto ON produto.id_categoria = categoria.id
GROUP BY categoria.descricao;

-- Liste cada fornecedor e a média do valor de custo dos produtos fornecidos. a. Mostre apenas fornecedores que possuem produtos cadastrados.

SELECT
    pessoa_juridica.razao_social AS nome_fornecedor,
    AVG(produto.valor_custo) AS media_valor_custo
FROM geral.pessoa_juridica
INNER JOIN vendas.produto ON produto.id_fornecedor = pessoa_juridica.id
GROUP BY pessoa_juridica.razao_social;

-- Liste cada produto e o total de itens vendidos mostre apenas produtos que possuem itens de nota fiscal cadastrados e considere apenas produtos com valor de venda maior que 50.

SELECT
    produto.nome AS nome_produto,
    produto.valor_venda,
    SUM(item_nota_fiscal.quantidade) AS total_itens_vendidos
FROM vendas.produto
INNER JOIN vendas.item_nota_fiscal ON item_nota_fiscal.id_produto = produto.id
WHERE produto.valor_venda > 50
GROUP BY produto.nome, produto.valor_venda;

-- Liste cada categoria e a quantidade de produtos cadastrados. a. Mostre todas as categorias, inclusive categorias sem produtos

SELECT
    categoria.descricao AS nome_categoria,
    COUNT(produto.id) AS quantidade_produtos
FROM vendas.categoria
LEFT JOIN vendas.produto ON produto.id_categoria = categoria.id
GROUP BY categoria.descricao;

--Liste cada vendedor e o total vendido em suas notas fiscais. Mostre apenas vendedores que possuem notas fiscais e itens cadastrados, considerando apenas vendas de 2015.


SELECT
    pessoa_fisica.nome AS nome_vendedor,
    SUM(item_nota_fiscal.valor_venda_real) AS total_vendido
FROM geral.pessoa_fisica
INNER JOIN vendas.nota_fiscal ON nota_fiscal.id_vendedor = pessoa_fisica.id
INNER JOIN vendas.item_nota_fiscal ON item_nota_fiscal.id_nota_fiscal = nota_fiscal.id
WHERE nota_fiscal.data_venda BETWEEN '2015-01-01' AND '2015-12-31'
GROUP BY pessoa_fisica.nome;

-- EXERCICIOUS GROUP BY 02

-- Liste cada nota fiscal e o valor 1. total vendido. Mostre apenas notas fiscais que possuem itens cadastrados e considere apenas itens com valor devenda maior que 100.

SELECT
    nota_fiscal.numero_nf,
    nota_fiscal.data_venda,
    SUM(item_nota_fiscal.valor_venda_real) AS total_vendido
FROM vendas.nota_fiscal
INNER JOIN vendas.item_nota_fiscal ON item_nota_fiscal.id_nota_fiscal = nota_fiscal.id
WHERE item_nota_fiscal.valor_venda_real > 100
GROUP BY nota_fiscal.numero_nf, nota_fiscal.data_venda;

-- Liste cada categoria e a média do valor de venda dos produtos. a. Mostre apenas as categorias 'ELETRODOMESTICOS', 'MOVEIS' e 'CELULARES'.

SELECT
    categoria.descricao AS nome_categoria,
    AVG(produto.valor_venda) AS media_valor_venda
FROM vendas.categoria
INNER JOIN vendas.produto ON produto.id_categoria = categoria.id
WHERE categoria.descricao IN ('ELETRODOMESTICOS', 'MOVEIS', 'CELULARES')
GROUP BY categoria.descricao;

-- Liste cada cargo e a média salarial das lotações. Mostre apenas cargos que possuem lotações cadastradas e considere apenas salários maiores que 1500.

SELECT
    cargo.descricao AS nome_cargo,
    AVG(lotacao.salario) AS media_salarial
FROM rh.cargo
INNER JOIN rh.lotacao ON lotacao.id_cargo = cargo.id
WHERE lotacao.salario > 1500
GROUP BY cargo.descricao;

-- Liste cada departamento, o menor e o maior salário registrado em lotação. a. Mostre apenas departamentos que possuem lotações cadastradas

SELECT
    departamento.descricao AS nome_departamento,
    MIN(lotacao.salario) AS menor_salario,
    MAX(lotacao.salario) AS maior_salario
FROM rh.departamento
INNER JOIN rh.lotacao ON lotacao.id_departamento = departamento.id
GROUP BY departamento.descricao;

-- Liste cada vendedor e a maior venda realizada em uma nota fiscal. a. Mostre apenas vendedores que possuem notas fiscais com itens cadastrados.

SELECT
    pessoa_fisica.nome AS nome_vendedor,
    MAX(item_nota_fiscal.valor_venda_real) AS maior_venda
FROM geral.pessoa_fisica
INNER JOIN vendas.nota_fiscal ON nota_fiscal.id_vendedor = pessoa_fisica.id
INNER JOIN vendas.item_nota_fiscal ON item_nota_fiscal.id_nota_fiscal = nota_fiscal.id
GROUP BY pessoa_fisica.nome;

-- EXERCICIOS GROUP BY 03

-- Liste cada vendedor, a quantidade de vendas e a quantidade de clientes diferentes 1. atendidos. a. Mostre apenas vendedores que possuem notas fiscais cadastradas no ano de 2024.

SELECT
    pessoa_fisica.nome AS nome_vendedor,
    COUNT(nota_fiscal.id) AS quantidade_vendas,
    COUNT(DISTINCT nota_fiscal.id_cliente) AS quantidade_clientes_diferentes
FROM geral.pessoa_fisica
INNER JOIN vendas.nota_fiscal ON nota_fiscal.id_vendedor = pessoa_fisica.id
WHERE nota_fiscal.data_venda BETWEEN '2015-01-01' AND '2015-12-31'
GROUP BY pessoa_fisica.nome;

SELECT DISTINCT
    EXTRACT(YEAR FROM nota_fiscal.data_venda) AS ano
FROM vendas.nota_fiscal
ORDER BY ano;

-- Liste cada pessoa física e a quantidade de contatos cadastrados. a. Mostre todas as pessoas físicas, inclusive aquelas sem contato.

SELECT
    pessoa_fisica.nome AS nome_pessoa,
    COUNT(contato.id) AS quantidade_contatos
FROM geral.pessoa_fisica
LEFT JOIN geral.contato ON contato.id_pessoa = pessoa_fisica.id
GROUP BY pessoa_fisica.nome;

-- Liste cada cidade e a quantidade de bairros cadastrados. a. Mostre todas as cidades, inclusive cidades sem bairros cadastrados.

SELECT
    cidade.descricao AS nome_cidade,
    COUNT(bairro.id) AS quantidade_bairros
FROM geral.cidade
LEFT JOIN geral.bairro ON bairro.id_cidade = cidade.id
GROUP BY cidade.descricao;
