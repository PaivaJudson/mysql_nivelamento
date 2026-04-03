/*
Definição 
    Variáveis são espaços de memória temporários usados para armazenar valores durante a execução de comandos SQL.
Elas servem para:
	- Guardar resultados intermediários
	- Evitar repetição de valores
	- Controlar lógica em scripts
    
Existem 2 tipos principais:
	| Tipo                | Nome          | Onde usar         |
	| --------------------| ------------- | ----------------- |
	| Variáveis de sessão | `@var`        | Queries normais   |
	| Variáveis locais    | `DECLARE var` | Stored procedures |
    
NOTA: Variáveis no MySQL NÃO suportam arrays (listas estruturadas) como em Python/JavaScript. Elas armazenam valores escalares (um único valor por vez).
*/


/* 
								1 ºGrupo

1 - Qual o preço médio dos produtos?
    
2 - Quais produtos estão acima da média de preço?

3 - Qual a receita total de vendas?

4 - Quais vendas estão acima da média de receita?

5 - Calcule o lucro total. Sabe-se que o lucro é o total das receitas - Total dos Custos 
    
*/

# 1 - Qual o preço médio dos produtos?

SET @media_preco = (
	SELECT AVG(Preco_Unit)
    FROM produtos
);

SELECT @media_preco;


# 2 - Quais produtos estão acima da média de preço?

SET @media_preco = (
	SELECT AVG(Preco_Unit) Total
    FROM produtos
);

SELECT *
FROM produtos
WHERE Preco_Unit < @media_preco;


SET @i = 0;

SELECT 
	@i := @i + 1,
    t.*
FROM (
    SELECT 
		produtos.*
	FROM produtos
	WHERE Preco_Unit > (
		SELECT AVG(Preco_Unit) 
		FROM produtos
    )
	ORDER BY Custo_Unit DESC
) t;


SET @marcas = "DELL,SONY,SAMSUNG";

SELECT *
FROM produtos
WHERE FIND_IN_SET(Marca_Produto, @marcas);


CREATE TEMPORARY TABLE marcas(
	nome TEXT
);

INSERT INTO marcas VALUES('DELL'), ('SONY');

SELECT *
FROM produtos
WHERE Marca_Produto IN (
	SELECT nome 
    FROM marcas
);

# Excluindo a tabela temporária
DROP TEMPORARY TABLE Marcas;