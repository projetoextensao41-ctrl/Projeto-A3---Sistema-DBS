
CREATE OR REPLACE 	PROCEDURE	PR_DEL_FORN_POR_CODIGO
                                	(P_CD_FORNECEDOR		in 	number
					,P_MENS				out	varchar2)	is

/**************************************************************************************************************
Nome da Procedure : PR_DEL_FORN_POR_CODIGO
Propósito	  : Apagar Registro do Fornecedor.
**************************************************************************************************************/
	-- Variáveis:
	v_erro exception;

begin

		begin

			delete
			from	fornecedor
			where	cd_fornecedor = p_cd_fornecedor;

		exception

			when others	then

			p_mens := 'Erro ao Apagar Registro da tabela FORNECEDOR. Erro:'||sqlerrm;
			raise   v_erro;
		end;

		commit;

exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_DEL_FORN_POR_CODIGO. Erro Geral: '||sqlerrm;
end	PR_DEL_FORN_POR_CODIGO;
/
