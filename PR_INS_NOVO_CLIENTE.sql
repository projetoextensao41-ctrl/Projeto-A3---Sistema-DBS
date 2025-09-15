
CREATE OR REPLACE 	PROCEDURE	PR_INS_NOVO_CLIENTE
                                	(P_NM_CLIENTE		in out	varchar2
					,P_CD_CLIENTE		in out	number
					,P_DS_ENDERECO		in out	varchar2
					,P_NM_BAIRRO		in out	varchar2
					,P_NM_MUNICIPIO		in out	varchar2
					,P_ID_UNIDADE_FEDER	in out	varchar2
					,P_ID_CEP		in out	number
					,P_NR_DDD_TELEFONE	in out	number
					,P_NR_TELEFONE		in out	number
					,P_MENS			out	varchar2)	is

/**************************************************************************************************************
Nome da Procedure : PR_INS_NOVO_CLIENTE
Propósito	  : Inserir dados do Cliente.
**************************************************************************************************************/
	-- Variáveis:
	v_erro exception;
	v_cd_cliente	cliente.cd_cliente%type;
begin

		begin
	 		select max(nvl(cd_cliente,0))+1
			into	v_cd_cliente
			from	cliente;

		exception
	 		when no_data_found then
				v_cd_cliente := 1;
	 		when	others then
				p_mens := 'Erro ao Selecionar Código na Tabela CLIENTE. Erro:'||sqlerrm;
				raise   v_erro;
		end;

		begin

			insert	into	cliente	(cd_cliente
						,nm_cliente
						,ds_endereco
						,nm_bairro
						,nm_municipio
						,id_unidade_federacao
						,id_cep
						,nr_ddd_fone
						,nr_telefone)
				values		(v_cd_cliente
						,p_nm_cliente
						,p_ds_endereco
						,p_nm_bairro
						,p_nm_municipio
						,p_id_unidade_feder
						,p_id_cep
						,p_nr_ddd_telefone
						,p_nr_telefone);

		exception

			when others	then
				p_mens := 'Erro ao Inserir Registro na tabela CLIENTE. Erro:'||sqlerrm;
				raise   v_erro;
		end;

		commit;

exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_INS_NOVO_CLIENTE. Erro Geral: '||sqlerrm;
end	PR_INS_NOVO_CLIENTE;
/
