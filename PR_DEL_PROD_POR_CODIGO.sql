
CREATE OR REPLACE 	PROCEDURE	PR_DEL_PROD_POR_CODIGO
                                	(P_CD_PRODUTO	in 	number
					,P_MENS		out	varchar2)	is

/**************************************************************************************************************
Nome da Procedure : PR_DEL_PROD_POR_CODIGO
Propósito	  : Apagar Registro do Produto.
**************************************************************************************************************/
	-- Variáveis:
	v_erro exception;

begin

		begin

			delete
			from	produto
			where	cd_produto = p_cd_produto;

		exception

			when others	then

			p_mens := 'Erro ao Apagar Registro da tabela PRODUTO. Erro:'||sqlerrm;
			raise   v_erro;
		end;

		commit;

exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_DEL_PROD_POR_CODIGO. Erro Geral: '||sqlerrm;
end	PR_DEL_PROD_POR_CODIGO;
/
