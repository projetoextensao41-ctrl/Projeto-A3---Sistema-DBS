CREATE OR REPLACE 	PROCEDURE	PR_INS_NOVO_FORNECEDOR
			            	(P_CD_FORNECEDOR		in out	number
					,P_NM_FORNECEDOR		in out	varchar2
					,P_DS_ENDERECO			in out	varchar2
					,P_NM_BAIRRO			in out	varchar2
					,P_NM_MUNICIPIO			in out	varchar2
					,P_ID_UNIDADE_FEDERACAO		in out	varchar2
					,P_ID_CEP			in out	number
					,P_NR_DDD_FONE			in out	number
					,P_NR_TELEFONE			in out	number
					,P_MENS				out	varchar2)	is
/**************************************************************************************************************
Nome da Procedure : PR_INS_NOVO_FORNECEDOR
Propósito	  : Inserir Fornecedor.
**************************************************************************************************************/
	-- Variáveis:
	v_erro 			exception;
	v_cd_fornecedor		fornecedor.cd_fornecedor%type;

begin

		begin

		select max(nvl(cd_fornecedor,0))+1
		into	v_cd_fornecedor
		from	fornecedor;

		exception

			when no_data_found then
				v_cd_fornecedor := 1;

			when	others then
				p_mens := 'Erro ao Selecionar Código na Tabela FORNECEDOR. Erro:'||sqlerrm;
				raise   v_erro;
		end;

		begin

			insert into fornecedor	 (cd_fornecedor
						,nm_fornecedor
						,ds_endereco
						,nm_bairro
						,nm_municipio
						,id_unidade_federacao
						,id_cep
						,nr_ddd_fone
						,nr_telefone)
				values		(v_cd_fornecedor
						,p_nm_fornecedor
						,p_ds_endereco
						,p_nm_bairro
						,p_nm_municipio
						,p_id_unidade_federacao
						,p_id_cep
						,p_nr_ddd_fone
						,p_nr_telefone);


		exception

			when others	then

			p_mens := 'Erro ao Inserir Registro da tabela FORNECEDOR. Erro:'||sqlerrm;
			raise   v_erro;
		end;

		commit;

exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_INS_NOVO_FORNECEDOR. Erro Geral: '||sqlerrm;
end	PR_INS_NOVO_FORNECEDOR;
/
