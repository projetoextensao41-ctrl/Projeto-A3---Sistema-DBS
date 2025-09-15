
CREATE OR REPLACE 	PROCEDURE PR_SEL_CLIENTE_POR_NOME
                                	(P_NM_CLIENTE		in out	varchar2
					,P_CD_CLIENTE		in out	number
					,P_DS_ENDERECO		in out	varchar2
					,P_NM_BAIRRO		in out	varchar2
					,P_NM_MUNICIPIO		in out	varchar2
					,P_ID_UNIDADE_FEDERAC	in out	varchar2
					,P_ID_CEP		in out	number
					,P_NR_DDD_TELEFONE	in out	number
					,P_NR_TELEFONE		in out	number
					,P_MENS			out	varchar2)	is

/**************************************************************************************************************
Nome da Procedure : PR_SEL_CLIENTE_POR_NOME
Propósito	  : Retornar dados do Cliente.
**************************************************************************************************************/
	-- Variáveis:
	v_erro exception;

begin

	begin

		select	cd_cliente,
			nm_cliente
			ds_endereco,
			nm_bairro,
			nm_municipio,
			id_unidade_federacao,
			id_cep,
			nr_ddd_fone,
			nr_telefone
		into	p_cd_cliente,
			p_nm_cliente,
			p_nm_bairro,
			p_nm_municipio,
			p_id_unidade_federac,
			p_id_cep,
			p_nr_ddd_telefone,
			p_nr_telefone
		from	cliente
		where	nm_cliente like p_nm_cliente
		order by nm_cliente;

	exception
		when no_data_found then
			p_mens := 'Cliente não existe.';

		when others	then
			p_mens := 'Erro ao pesquisar na tabela CLIENTE. Erro:'||sqlerrm;
			raise   v_erro;
	end;


exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_SEL_CLIENTE_POR_NOME. Erro Geral: '||sqlerrm;
end	PR_SEL_CLIENTE_POR_NOME;
/
