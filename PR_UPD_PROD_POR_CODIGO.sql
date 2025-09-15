
CREATE OR REPLACE 	PROCEDURE	PR_UPD_PROD_POR_CODIGO
                                	(P_CD_PRODUTO		in 	number
					,P_NM_PRODUTO		in out	varchar2
					,P_CD_FORNECEDOR	in out	number
					,P_VL_PRODUTO		in out	number
					,P_QTDE_ESTOQUE		in out	number
					,P_MENS			out	varchar2)	is

/**************************************************************************************************************
Nome da Procedure : PR_UPD_FORN_POR_CODIGO
Propósito	  : Atualizar dados do Produto.
**************************************************************************************************************/
	-- Variáveis:
	v_erro exception;

begin

		begin

			update	produto
			set	nm_produto		=	p_nm_produto,
				cd_fornecedor		=	p_cd_fornecedor,
				vl_produto		=	p_vl_produto,
				qtde_estoque 		=	p_qtde_estoque
			where	cd_fornecedor 		= 	p_cd_fornecedor;

		exception

			when others	then

			p_mens := 'Erro ao Atualizar dados na tabela PRODUTO. Erro:'||sqlerrm;
			raise   v_erro;
		end;

		commit;

exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_UPD_PROD_POR_CODIGO. Erro Geral: '||sqlerrm;
end	PR_UPD_PROD_POR_CODIGO;
/
