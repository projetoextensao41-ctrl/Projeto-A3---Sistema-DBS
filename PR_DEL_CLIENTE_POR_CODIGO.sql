
CREATE OR REPLACE 	procedure	PR_DEL_CLIENTE_POR_CODIGO
                                	(P_CD_CLIENTE	in 	number
					,P_MENS		out	varchar2)	is

/**************************************************************************************************************
Nome da Procedure : PR_DEL_CLIENTE_POR_CODIGO
Propósito	  : Apagar Registro do Cliente.
**************************************************************************************************************/
	-- Variáveis:
	v_erro exception;

begin

		begin

			delete
			from	cliente
			where	cd_cliente = p_cd_cliente;

		exception

			when others	then

			p_mens := 'Erro ao Apagar Registro da tabela CLIENTE. Erro:'||sqlerrm;
			raise   v_erro;
		end;

		commit;

exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_DEL_CLIENTE_POR_CODIGO. Erro Geral: '||sqlerrm;
end	PR_DEL_CLIENTE_POR_CODIGO;
/
