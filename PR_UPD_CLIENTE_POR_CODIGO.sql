CREATE OR REPLACE 	PROCEDURE	PR_UPD_CLIENTE_POR_CODIGO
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
Nome da Procedure : PR_UPD_CLIENTE_POR_CODIGO
Propósito	  : Atualizar dados do Cliente.
**************************************************************************************************************/
	-- Variáveis:
	v_erro exception;

begin

		begin

			update	cliente
			set	nm_cliente	=	p_nm_cliente,
				ds_endereco	=	p_ds_endereco,
				nm_bairro	=	p_nm_bairro,
				nm_municipio	=	p_nm_municipio,
				id_unidade_federacao	=	p_id_unidade_feder,
				id_cep		=	p_id_cep,
				nr_ddd_fone	=	p_nr_ddd_telefone,
				nr_telefone	=	p_nr_telefone
			where	cd_cliente 	= 	p_cd_cliente;

		exception

			when others	then
				p_mens := 'Erro ao Atualizar na tabela CLIENTE. Erro:'||sqlerrm;
				raise   v_erro;
		end;

		commit;

exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_UPD_CLIENTE_POR_CODIGO. Erro Geral: '||sqlerrm;
end	PR_UPD_CLIENTE_POR_CODIGO;
/
