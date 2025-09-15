CREATE OR REPLACE 	PROCEDURE	PR_INS_NOVA_VENDA
                                	(P_CD_VENDA			in out	number
					,P_CD_CLIENTE			in out	number
					,P_CD_PRODUTO			in out	number
					,P_DT_VENDA			in out	date
					,P_QTDE_PRODUTO			in out	number
					,P_MENS				out	varchar2)	is

/**************************************************************************************************************
Nome da Procedure : PR_INS_NOVA_VENDA
Propósito	  : Inserir dados da Venda.
**************************************************************************************************************/
	-- Variáveis:
	v_erro 		exception;
	v_cd_venda	venda.cd_venda%type;

begin

		begin
	       		select max(nvl(cd_venda,0))+1
			into	v_cd_venda
			from	venda;

		exception
	       		when no_data_found then
				v_cd_venda := 1;
	       		when	others then
				p_mens := 'Erro ao Selecionar Código na Tabela VENDA. Erro:'||sqlerrm;
				raise   v_erro;
		end;

		begin

			insert	into	venda	(cd_venda
						,cd_cliente
						,cd_produto
						,dt_venda
						,qtde_produto)
				values		(v_cd_venda
						,p_cd_cliente
						,p_cd_produto
						,p_dt_venda
						,p_qtde_produto);
		exception

			when others	then
				p_mens := 'Erro ao Inserir registro na tabela VENDA. Erro:'||sqlerrm;
				raise   v_erro;
		end;

		commit;

exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_INS_NOVA_VENDA. Erro Geral: '||sqlerrm;
end	PR_INS_NOVA_VENDA;
/
