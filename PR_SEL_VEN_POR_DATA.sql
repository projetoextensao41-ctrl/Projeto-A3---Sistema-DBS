
CREATE OR REPLACE 	PROCEDURE	PR_SEL_VENDA_POR_DATA
                                	(P_DT_INICIO		in	date
					,P_DT_FINAL		in 	date
					,P_CD_VENDA		in out	number
					,P_NM_PRODUTO		in out	varchar2
					,P_NM_CLIENTE		in out	varchar2
					,P_DT_VENDA		in out	date
					,P_QTDE_PRODUTO		in out	number
					,P_MENS			out	varchar2)	is

/**************************************************************************************************************
Nome da Procedure : PR_SEL_VENDA_POR_DATA
Propósito	  : Retornar dados da Venda.
**************************************************************************************************************/
	-- Variáveis:
	v_erro exception;

begin

		begin

			select	v.cd_venda,
				p.nm_produto,
				c.nm_cliente,
				v.dt_venda,
				v.qtde_produto
			into	p_cd_venda,
				p_nm_produto,
				p_nm_cliente,
				p_dt_venda,
				p_qtde_produto
			from	venda 		v,
				produto 	p,
				cliente 	c
			where	v.cd_produto 	=	p.cd_produto
			and	v.cd_cliente	=	c.cd_cliente
			and	v.dt_venda	between p_dt_inicio and p_dt_final;

		exception
			when no_data_found then
				p_mens := 'Venda não encontrada.';

			when others	then
				p_mens := 'Erro ao pesquisar na tabela VENDA. Erro:'||sqlerrm;
				raise   v_erro;
		end;


exception
	when	v_erro	then
		null;
	when	others	then
		p_mens	:=	'PR_SEL_VENDA_POR_DATAErro Geral: '||sqlerrm;
end	PR_SEL_VENDA_POR_DATA;
/
