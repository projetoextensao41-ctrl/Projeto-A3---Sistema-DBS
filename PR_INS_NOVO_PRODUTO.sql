CREATE OR REPLACE 	PROCEDURE PR_INS_NOVO_PRODUTO
			            	(P_CD_PRODUTO		in out	number
					,P_NM_PRODUTO		in out	varchar2
					,P_CD_FORNECEDOR	in out	number
					,P_VL_PRODUTO		in out	number
					,P_QTDE_ESTOQUE		in out	number
					,P_MENS			out	varchar2)	is
/**************************************************************************************************************
Nome da Procedure : PR_INS_NOVO_PRODUTO
Propósito	  : Inserir Produto.
**************************************************************************************************************/
	-- Variáveis:
	v_erro 			exception;
	v_cd_produto		produto.cd_produto%type;

begin
		begin
			select max(nvl(cd_produto,0))+1
			into	v_cd_produto
			from	produto;

		exception

			when no_data_found then
				v_cd_produto := 1;

			when	others then
				p_mens := 'Erro ao Selecionar Código na Tabela PRODUTO. Erro:'||sqlerrm;
				raise   v_erro;
		end;

		begin

			insert	into 	produto
					(cd_produto
					,nm_produto
					,cd_fornecedor
					,vl_produto
					,qtde_estoque)
			values		(v_cd_produto
					,p_nm_produto
					,p_cd_fornecedor
					,p_vl_produto
					,p_qtde_estoque);

		exception

			when others	then

			p_mens := 'Erro ao Inserir Registro da tabela PRODUTO. Erro:'||sqlerrm;
			raise   v_erro;
		end;

		commit;
exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_INS_NOVO_PRODUTO. Erro Geral: '||sqlerrm;
end	PR_INS_NOVO_PRODUTO;
/
