
CREATE OR REPLACE 	PROCEDURE	PR_SEL_FORN_POR_NOME
                                	(P_NM_FORNECEDOR		in	varchar2
					,P_NM_FORNECEDOR_SAIDA		out	varchar2
					,P_CD_FORNECEDOR		out	number
					,P_DS_ENDERECO			out	varchar2
					,P_NM_BAIRRO			out	varchar2
					,P_NM_MUNICIPIO			out	varchar2
					,P_ID_UNIDADE_FEDERACAO		out	varchar2
					,P_ID_CEP			out	number
					,P_NR_DDD_FONE			out	number
					,P_NR_TELEFONE			out	number
					,P_MENS				out	varchar2)	is

/**************************************************************************************************************
Nome da Procedure : PR_SEL_FORN_POR_NOME
Propósito	  : Retornar dados do Fornecedor.
**************************************************************************************************************/
	-- Variáveis:
	v_erro exception;

begin

		begin

			select	cd_fornecedor
				,nm_fornecedor,
				ds_endereco,
				nm_bairro,
				nm_municipio,
				id_unidade_federacao,
				id_cep,
				nr_ddd_fone,
				nr_telefone
			into	p_cd_fornecedor,
				p_nm_fornecedor_saida,
				p_ds_endereco,
				p_nm_bairro,
				p_nm_municipio,
				p_id_unidade_federacao,
				p_id_cep,
				p_nr_ddd_fone,
				p_nr_telefone
			from	fornecedor
			where	nm_fornecedor like p_nm_fornecedor
			order by nm_fornecedor;

		exception
			when no_data_found then
				p_mens := 'Fornecedor não existe.';

			when others	then
				p_mens := 'Erro ao pesquisar na tabela FORNECEDOR. Erro:'||sqlerrm;
				raise   v_erro;
		end;


exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_SEL_FORN_POR_NOME. Erro Geral: '||sqlerrm;
end	PR_SEL_FORN_POR_NOME;
/
