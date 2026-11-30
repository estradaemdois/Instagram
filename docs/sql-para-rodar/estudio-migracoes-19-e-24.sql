-- Rodar no Supabase → SQL Editor → New query → colar tudo → Run (uma vez só).

-- estudioemdois · Migração 19: a chave de integração pode REMARCAR data e horário de um pedido.
--
-- Pedido da responsável (18/11/2026): o Claude ajusta datas e horários sem ela precisar abrir o estúdio.
-- Continua valendo: a chave não aprova, não publica, não cancela e não apaga.
--   - Rascunho ou aguardando aprovação: muda a data (quem criou o pedido ou quem aprova na conta).
--   - Agendado ou com falha: usa o fluxo oficial "remarcar" (transicionar_pedido, só administradoras).
--   - Publicado ou cancelado: não muda.
-- Tudo fica no histórico.

create function public.integracao_remarcar_pedido(p_hash text, p_pedido uuid, p_data_hora timestamptz)
returns table (estado text, data_hora timestamptz)
language plpgsql security definer set search_path = '' as $$
declare
  v_pessoa uuid := public.integracao_assumir(p_hash);
  v public.pedidos;
begin
  select * into v from public.pedidos where id = p_pedido;
  if not found or not public.tem_acesso_conta(v.conta_id) then
    raise exception 'Pedido não encontrado.' using errcode = 'P0002';
  end if;
  if p_data_hora is null or p_data_hora <= now() then
    raise exception 'A nova data e horário precisam estar no futuro.' using errcode = '22023';
  end if;

  if v.estado in ('rascunho', 'aguardando_aprovacao') then
    if v.criado_por <> v_pessoa and not public.pode_aprovar(v.conta_id) then
      raise exception 'Sem permissão para remarcar este pedido.' using errcode = '42501';
    end if;
    update public.pedidos set data_hora_publicacao = p_data_hora where id = v.id;
    perform public.registrar_historico('pedido_remarcado', v.conta_id, v.id, v.estado, v.estado,
      jsonb_build_object('data_anterior', v.data_hora_publicacao, 'data_nova', p_data_hora, 'origem', 'integracao'));
  elsif v.estado in ('agendado', 'falhou') then
    v := public.transicionar_pedido(p_pedido, 'remarcar', null, p_data_hora);
  else
    raise exception 'Este pedido não pode mais ser remarcado (situação: %).', v.estado using errcode = '22023';
  end if;

  return query select p.estado, p.data_hora_publicacao from public.pedidos p where p.id = p_pedido;
end $$;
revoke execute on function public.integracao_remarcar_pedido(text, uuid, timestamptz) from public, anon, authenticated;
grant execute on function public.integracao_remarcar_pedido(text, uuid, timestamptz) to service_role;

-- estudioemdois · Migração 24: a chave de integração pode LISTAR e CANCELAR pedidos ainda não aprovados.
--
-- Pedido da responsável (30/11/2026): com a publicação automática funcionando, ela quer que o Claude
-- consiga tirar do estúdio os pedidos que ainda estão para aprovar, sem ela abrir um por um.
-- Limites (de propósito):
--   - Só cancela pedidos em RASCUNHO ou AGUARDANDO APROVAÇÃO. Agendados (já aprovados), publicados
--     e com falha continuam só com a responsável, pelo estúdio.
--   - Usa o fluxo oficial "cancelar" (transicionar_pedido): mesmas permissões e histórico da tela.
--   - Não exclui nada: o pedido fica como "cancelado" e pode ser excluído depois pela tela.
-- A listagem devolve só pedidos das contas a que a dona da chave tem acesso.

create function public.integracao_listar_pedidos(p_hash text, p_perfil text, p_estados text[] default null)
returns table (id uuid, estado text, formato text, data_hora timestamptz, criado_em timestamptz, legenda text)
language plpgsql security definer set search_path = '' as $$
declare
  v_pessoa uuid := public.integracao_assumir(p_hash);
  v_conta uuid;
begin
  select c.id into v_conta from public.contas c
    where c.perfil_instagram = lower(regexp_replace(btrim(coalesce(p_perfil, '')), '^@+', ''));
  if v_conta is null or not public.tem_acesso_conta(v_conta) then
    raise exception 'Conta não encontrada ou sem acesso: @%.', p_perfil using errcode = 'P0002';
  end if;

  return query
    select p.id, p.estado::text, p.formato::text, p.data_hora_publicacao, p.criado_em, left(coalesce(p.legenda, ''), 120)
    from public.pedidos p
    where p.conta_id = v_conta
      and (p_estados is null or p.estado::text = any (p_estados))
    order by p.data_hora_publicacao nulls last, p.criado_em
    limit 300;
end $$;
revoke execute on function public.integracao_listar_pedidos(text, text, text[]) from public, anon, authenticated;
grant execute on function public.integracao_listar_pedidos(text, text, text[]) to service_role;

create function public.integracao_cancelar_pedido(p_hash text, p_pedido uuid, p_motivo text default null)
returns text
language plpgsql security definer set search_path = '' as $$
declare
  v_pessoa uuid := public.integracao_assumir(p_hash);
  v public.pedidos;
begin
  select * into v from public.pedidos where id = p_pedido;
  if not found or not public.tem_acesso_conta(v.conta_id) then
    raise exception 'Pedido não encontrado.' using errcode = 'P0002';
  end if;
  if v.estado = 'cancelado' then
    return 'cancelado';
  end if;
  if v.estado not in ('rascunho', 'aguardando_aprovacao') then
    raise exception 'A integração só cancela pedidos ainda não aprovados (situação: %). Cancele pelo estúdio.', v.estado
      using errcode = '22023';
  end if;
  v := public.transicionar_pedido(p_pedido, 'cancelar',
         coalesce(nullif(btrim(p_motivo), ''), 'Cancelado pela integração (Claude).'), null);
  return v.estado;
end $$;
revoke execute on function public.integracao_cancelar_pedido(text, uuid, text) from public, anon, authenticated;
grant execute on function public.integracao_cancelar_pedido(text, uuid, text) to service_role;
