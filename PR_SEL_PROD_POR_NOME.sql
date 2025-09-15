
CREATE OR REPLACE 	PROCEDURE	PR_SEL_PROD_POR_NOME
                                	(P_NM_PRODUTO		in out	varchar2
					,P_CD_PRODUTO		in out	number
					,P_CD_FORNECEDOR	in out	number
					,P_VL_PRODUTO		in out	number
					,P_QTDE_ESTOQUE		in out	number
					,P_MENS			out	varchar2)	is

/**************************************************************************************************************
Nome da Procedure : PR_SEL_PROD_POR_NOME
Propósito	  : Retornar dados do Produto.
**************************************************************************************************************/
	-- Variáveis:
	v_erro exception;

begin

		begin

			select	cd_produto,
				nm_produto,
				cd_fornecedor,
				vl_produto,
				qtde_estoque
			into	p_cd_produto,
				p_nm_produto,
				p_cd_fornecedor,
				p_vl_produto,
				p_qtde_estoque
			from	produto
			where	nm_produto like p_nm_produto
			order   by nm_produto;

		exception
			when no_data_found then
				p_mens := 'Produto não existe.';

			when others	then
				p_mens := 'Erro ao pesquisar na tabela PRODUTO. Erro:'||sqlerrm;
				raise   v_erro;
		end;


exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_SEL_PROD_POR_NOME. Erro Geral: '||sqlerrm;
end	PR_SEL_PROD_POR_NOME;
/
