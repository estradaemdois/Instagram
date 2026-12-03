# Continuidade · Fábrica de Conteúdo (atualizado 23/11/2026)

> ⛔ **23/11/2026: a responsável CANCELOU o sistema de vários agentes.** Voltar ao modo direto (o Claude escreve seguindo o kit, fotos reais do Pexels, modelo `Carrossel` igual ao do alcoolismo). O resto deste documento é histórico.


**Para retomar numa sessão nova, peça:**
> "Leia `docs/continuidade.md` e continue a partir dele."

Branch de trabalho: `claude/nifty-albattani-owiail` (ainda não está no `main`).


## ⏭️ Próximo passo imediato (23/11/2026)
**Carrossel "Prosperidade" (`producoes/2026-11-23-apometria-prosperidade/`)**: roteiro v3 APROVADO (Lupa 8,83 + Guardiã) e comandos visuais aprovados pelo Crivo em `07-prompts-gemini.md`. **Falta gerar as 5 imagens.** ✅ A responsável já autorizou o **Kling** (23/11): usar a skill `kling-ai:kling-ai-generate-image` (text_to_image, 4:5, 2K, 1 imagem por lâmina), seguindo as regras de cobrança do plugin (mostrar resumo e pedir o "pode gerar" antes). Gemini API fica como alternativa.
1. Conferir se a chave existe: `env | grep -c GEMINI_API_KEY` (não imprimir o valor).
2. Gerar as 5 imagens pela API do Gemini (modelo de imagem do Gemini; formato vertical 4:5), usando "ESTILO DA SÉRIE" + COMANDO de cada lâmina; salvar em `imagens/s1.jpg`…`s5.jpg` recortadas para 1080x1350.
3. Olho confere cada imagem contra "Conferir na imagem"; refazer só a que falhar.
4. Moldura monta com o modelo de carrossel. A responsável quer **visual novo** (imagem ocupando a lâmina inteira, texto no espaço vazio da cena; a lâmina 3 tem o texto embaixo). Ajustar o degradê para não virar "faixa verde" igual aos anteriores.
5. Enviar as lâminas e a legenda (está em `04-roteiro.md`).

Se não houver `GEMINI_API_KEY`: a responsável pode autorizar o Kling (conector `kling-ai` já aparece, precisa de autorização em claude.ai/customize/connectors) ou gerar no Gemini do navegador e mandar as imagens.

## Produções até agora
| Pasta | Formato | Situação |
|---|---|---|
| `2026-11-14-apometria-alcoolismo` | Carrossel 7 | Aprovado, rascunho no estúdio |
| `2026-11-15-apometria-pesadelos` | Carrossel 8 | Pronto, mas reprovado no visual/linguagem; não publicar |
| `2026-11-15-apometria-reels-01` | Reels 47 s | Pronto (narração vidIQ, cenas do astral em motion graphics); aguardando opinião |
| `2026-11-23-apometria-prosperidade` | Carrossel 5 | Texto aprovado; faltam imagens (Gemini) |

## Ferramentas (decisão de 23/11)
- **vidIQ: só pesquisa** (comentários, outliers, palavras-chave). ~40 créditos restantes no ciclo até 15/12.
- **Criação de imagens/vídeos: Gemini** (via `GEMINI_API_KEY`) ou Kling (após autorização).

## Onde estamos (histórico de 15/11)
1. Fábrica montada (Fase 1): 9 agentes + Maestro (`.claude/agents/`, `.claude/skills/produzir/`), critérios (`docs/criterios.md`), kit da Apometria (`marcas/apometria-brasil/`), modelo de carrossel (`modelos/remotion/`).
2. Produção de teste "pesadelos recorrentes" (`producoes/2026-11-15-apometria-pesadelos/`): concluída, 8 lâminas. **A responsável não gostou**: linguagem ainda genérica e **visual idêntico ao carrossel anterior**. Não publicar.
3. vidIQ conectado e funcionando (comentários do YouTube, outliers de Instagram/TikTok, palavras-chave). Plano com **150 créditos/mês, 5 por busca**: usar com moderação. Primeira pesquisa salva em `marcas/apometria-brasil/pesquisa/`.
4. Kling: a responsável gerou uma chave (a primeira ficou exposta no chat; pedimos para apagar e gerar outra). A nova deve estar no ambiente como `KLING_API_KEY`. Conferir com `env | grep -c KLING` (sem imprimir o valor) e testar a API antes de qualquer geração.

## O que a responsável pediu (15/11) e ainda NÃO foi feito
Ver também `marcas/apometria-brasil/aprendizados.md`.
- **Juiz de tema (Termômetro)**: julgar se o assunto é interessante/em alta antes de escrever (dados do vidIQ).
- **Linguagem natural de verdade**, usando o vocabulário real do público (pasta `pesquisa/`).
- **Conteúdo autêntico com imagens/vídeos gerados por IA (Kling)** que representem fielmente o processo do astral descrito no texto/narração. O modelo visual atual (foto + faixa verde) **não é mais o padrão**.
- **Juiz de crédito (Crivo)**: aprovar cada comando visual antes de gerar (fidelidade ao texto, viabilidade, necessidade). Gerar imagem primeiro, animar depois.
- **Edição profissional + som** que gere sentimento (apreensão/medo → alívio): agentes Voz (narração), Eco (som), Corte (edição, legendas, motion graphics).
- **Vídeos do terapeuta (Paulo) falando** + cenas geradas como representação. Confirmar se os vídeos da pasta "Terapia" do Drive são dele.
- **Curador**: usar material existente da internet só em temas muito interessantes e com direito de uso.
- **Agentes especialistas** (persona profissional em cada etapa) e **base de conhecimento do Paulo** (agente Mestre).
- **Aperfeiçoamento contínuo**: calibração dos juízes com as decisões dela + métricas dos posts.
- Ela quer **agentes e subagentes de verdade** (equipes com líder). Explicado: no Claude Code não há subagente dentro de subagente; para isso, versão "empresa" na plataforma da Anthropic (Managed Agents), que exige conta de API. Ela preferiu ver a produção primeiro.

## Nova equipe proposta (a construir)
Radar (tendências) · Sonda (dores/objeções) · Mestre (apometria/base do Paulo) · **Termômetro** (juiz do tema) · Faísca · Pena · Lupa · Guardiã · **Visionária** (diretora de arte do astral) · **Crivo** (juiz antes de gerar) · **Prisma** (Kling) · **Curador** · **Voz** · **Eco** · **Corte** · Olho.

## Ferramentas e chaves (ambiente)
| Serviço | Situação |
|---|---|
| vidIQ (conector) | ✅ conectado |
| Google Drive (conector) | ✅ conectado |
| Kling | chave a cadastrar como `KLING_API_KEY` |
| ElevenLabs | `ELEVENLABS_API_KEY` (pendente) |
| Apify | `APIFY_TOKEN` (pendente) |
| YouTube Data API | `YOUTUBE_API_KEY` (opcional, o vidIQ já cobre) |
| Rede | liberar reddit.com, quora.com, api.elevenlabs.io, api.apify.com (api.klingai.com já responde) |

## Avisos
- Chave da integração do estúdio também foi exposta no chat (14/11): lembrar a responsável de revogar em Saúde do sistema.
- Nunca gravar chaves em arquivos do repositório.


## Enviados ao estúdio em 26/11/2026 (aguardando aprovação)
- Carrossel "Um trabalho de magia perde a força sozinho?" (6 lâminas, legenda técnica) — 02/12 às 15h · pedido b3592804-130e-4ee8-b7c0-573d9d3b017d
- 4 stories da magia — 02/12 às 15h10, 15h30, 18h e 21h · pedidos 9fcab287…, 834439fe…, 1959c948…, 58a40148…
- Carrossel "Chips e implantes astrais" (capa em vídeo do Gemini + 5 lâminas, legenda técnica ajustada) — 28/11 às 15h · pedido 8c21a862-5bb9-486a-99d8-b1580888f669
- 4 stories dos implantes — 28/11 às 15h10, 15h30, 18h e 21h · pedidos 53723dfb…, 93fb9c31…, a3e4ff6a…, 232b86a7…
- Atenção: a integração do estúdio (Vercel) recusa envios acima de ~4,5 MB (erro 413). Comprimir vídeo (crf 27) e JPG (qualidade 82) antes de enviar. Reels de 25 s (15–17 MB) precisam ser comprimidos para caber.
- 26/11: carrossel da magia substituído — NOVO pedido 1b9e6264-123a-4d0e-9f48-5c29e898de21 (2 vídeos do Gemini + 4 fotos, última lâmina "Identificar, desfazer e proteger"), 02/12 às 15h. O pedido ANTIGO b3592804… (só fotos) deve ser excluído pela responsável. Stories da magia (9fcab287…, 834439fe…, 1959c948…, 58a40148…) continuam valendo.
- 25/11: 10 stories de depoimento enviados (aguardando aprovação), print às 12h e comentário às 12h05 — 26/11 (dep. 1), 29/11 (2), 01/12 (3), 03/12 (4), 05/12 (5). Pedidos 1fd8e889/01222462, 468387c9/1afc0c43, 27c65e12/1b8c2359, 3d2c3513/655e16d1, c89992fa/a6c27d07.
- Reels do Paulo "Sobre prosperidade": sem cortes, 1,1x, moldura + símbolo, 85 s · producoes/2026-11-26-apometria-paulo-prosperidade/final/reels.mp4 (ainda não enviado ao estúdio).
- 26/11: Reels "Sobre prosperidade" enviado ao estúdio (aguardando aprovação) — 29/11 às 15h · pedido bb9a9aae-570d-4bfd-bac6-fe371a6111c7. Versão comprimida (540p, 3,2 MB) por causa do limite de ~4,5 MB da integração; para qualidade total, trocar o vídeo no pedido pelo final/reels.mp4.

## Depoimentos novos no estúdio (26/11/2026) — 1 a cada 3 dias, print 12h + comentário 12h05
```
2026-11-27 01-relatorios 5ad892f2-11d9-4093-bf55-7abf1af0531d ee41f94b-4924-49d5-9091-ad51c77ad54b
2026-11-30 02-maria f21ec24d-d39c-4066-a622-b006c9a6aea6 31d42030-6294-456a-bd93-d0f0e8062d28
2026-12-03 03-sandra1 b84223a4-6c98-4687-a81f-ae18f70fe862 cbe9c4cd-7ae6-4cca-9894-fd193bd43048
2026-12-06 04-raquel1 da9e04b4-a286-41b5-bd58-4de1a853c8e6 3e502b6f-4c47-4e1a-b4c6-72b728c20341
2026-12-09 05-cibele 3e6b157e-d39d-4a68-836e-7de89762eadf 98cce593-3c30-422f-8dd9-4c02e0d8be5e
2026-12-12 06-ana 7d7fd294-7222-49ea-a33e-61e32600680d 0a5d115d-259a-4224-9ca0-795842b29641
2026-12-15 07-cristina b52f4f66-e71f-41ea-8f76-c421b1dc99ca 357f1977-58ef-48f8-a84a-73919eb52184
2026-12-18 08-daniel 28c767fd-28c5-4d21-82b4-4428ad544917 034090e2-3974-44bb-838b-cf20c2de582f
2026-12-21 09-eliaspaz 48ad45ac-7404-4d2d-8735-4660585a4d6b d2342bd8-5fd2-4712-8b9b-87ab3c51481e
2026-12-24 10-elisandra 84c24d94-1c97-44f7-a41a-9538545a0a35 4a433520-9a4e-4397-b77f-000411a8aeb4
2026-12-27 11-emilia 0deccba4-7e01-4cf3-b5a8-ca911483b332 db5c47a2-572b-41f4-af07-0cacc1f7e0e0
2026-12-30 12-felipe 2115b03c-ec48-43ba-8971-ed5b61cd7e3d 5ba3f003-0be6-4c1e-b6c9-b37d1613460e
2027-01-02 13-graciele 37357173-52f8-4550-89dc-e688c61260bb 0ce758bf-a6e1-4020-8ab5-5f41f3684c58
2027-01-05 14-heloisa 255b860d-62b7-4f15-b6d4-b29714f3069c 7439b6bb-cf7e-4e56-b2cc-21be156bde9b
2027-01-08 15-isabel dfd2faff-9615-417b-abc2-a649dfdf0ec6 88d65031-ddc4-4715-8e83-bf1c06a109ab
2027-01-11 16-mariaduas 86305239-e688-4fb2-a221-c076c4fb2f06 35731489-b5d8-45a0-9fbd-6f568780a44f
2027-01-14 17-mariaf 715931fd-4fb6-42d6-b158-867bc4db9f71 42098062-e794-44e4-9750-18d34723e581
2027-01-17 18-nelia 577ebb06-0566-4146-b352-316b0f9fd655 5a0ab413-95d4-443c-8ab1-970a04f00c6d
2027-01-20 19-nervosa 496a7e53-8f22-47b2-a024-da32bb74f9e3 a30f6b35-ffb5-40fa-8dd0-64b4639c9e5f
2027-01-23 20-raquel2 2de6f59e-1c7d-4657-8525-15f075bcb1c0 7b206ab2-35b6-4539-a3e2-b4877846a597
2027-01-26 21-ridel a2dcbc60-d96f-4747-bec1-41d550276e0d 781ba8c7-19b9-46c9-9db3-7e04ba649fe8
2027-01-29 22-sandra2 d95ad535-3bff-47da-8a35-89ca43321bf6 f44c72fc-784f-46f6-bc48-c351d4dc6bfa
2027-02-01 23-vinicius aa3a8b12-f83a-400b-bd86-8484b394d675 e83749df-76db-4b84-8cc5-ab621f5616ad
```
- Os 10 stories de depoimento antigos (pedidos 1fd8e889/01222462, 468387c9/1afc0c43, 27c65e12/1b8c2359, 3d2c3513/655e16d1, c89992fa/a6c27d07) devem ser EXCLUÍDOS pela responsável (a integração não exclui).
- Story de véspera da magia: 26/11 às 19h.
- 26/11: Reels 'Por que fazer Apometria?' enviado ao estúdio (aguardando aprovação) — 01/12 às 15h. Versão 540p comprimida; arquivo em boa qualidade: producoes/2026-11-26-apometria-paulo-uma-vez/final/reels-final.mp4 (21,5 MB).
- 27/11: story em vídeo de véspera da magia enviado — 01/12 às 19h (véspera do carrossel de 02/12). O story estático de véspera (445a4f1f, 26/11 19h) ficou obsoleto.
- 28/11: carrossel da magia com capa nova (vídeo do plano físico → espiritual) enviado — 28/11 às 18h · pedido fb215eba-8e18-493f-a594-0a180b43b436. 4 stories da magia reenviados para 28/11 (18h10, 18h30, 20h, 21h30). A remarcação pela integração falhou (função integracao_remarcar_pedido não existe no banco — migração 20261119000019 não aplicada). EXCLUIR: carrossel antigo 1b9e6264… e b3592804…, stories antigos da magia de 02/12 (9fcab287, 834439fe, 1959c948, 58a40148), story de suspense 3b30a4a9 (01/12) e 445a4f1f (26/11).
- 28/11 17h30: carrossel da magia VERSÃO FINAL (capa nova, lâmina 3 Grok com obsessor, lâmina 4 vídeo da mulher renovando, lâmina 5 cozinha, lâmina 6 Grok equipe B) — 28/11 às 18h · pedido ff8f429c-9f92-40db-abcf-bdcba7f041e4. EXCLUIR o fb215eba… (versão anterior).
- 28/11 17h37: pedido ff8f429c foi cancelado pela responsável; carrossel final da magia reenviado — 28/11 às 18h · pedido 1ff0a163-eae1-4d07-8efa-d6524d5e54c9.
- 28/11 17h52: 4 stories da magia reenviados — 17h55 (64102c86…), 18h30 (f4b9a8ad…), 20h (a095467e…), 21h30 (6badfac3…). Os stories anteriores de 28/11 (18h10/18h30/20h/21h30) devem ser excluídos se ainda existirem.
- 28/11 17h56: stories da magia REFEITOS com as imagens novas (stories/v2) — 18h05 (88ef4919…), 18h30 (80ca2e86…), 20h (871c6e9e…), 21h30 (c724bcf9…). EXCLUIR os de 17h52 com imagens antigas: 64102c86, f4b9a8ad, a095467e, 6badfac3.
- 28/11 18h10: stories 2–4 da magia refeitos (stories/v3: imagem inteira do carrossel, sem zoom, fundo desfocado) — 29/11 12h (ac59f908…), 29/11 20h (600ee1fd…), 30/11 19h (e401be38…). Story 1 (88ef4919, 28/11 18h05) mantido. EXCLUIR: 80ca2e86, 871c6e9e, c724bcf9 (v2) e 64102c86, f4b9a8ad, a095467e, 6badfac3 (antigos).
- 30/11 14h50: carrossel da inveja enviado — 01/12 às 19h · pedido 0dadb671-0890-4fd5-a267-dfada2bda2f9 (hashtags #explorer #apometria #apometriabrasil #paulorodriguesapometria; sem 🌿). Lâmina 5 ainda com a mulher diferente — se refizer, cancelar este pedido e reenviar.
- 30/11 15h52: stories de curiosidade da inveja — enquete (sem foto, para figurinha de enquete real; modo 'Eu posto pelo celular') 30/11 19h · be446fae…; prévia com fundo borrado 30/11 20h30 · 64fe00f5…
- 30/11 16h: carrossel da inveja REENVIADO com lâmina 5 da mesma mulher e hashtags novas — 01/12 19h · pedido 2bea245c-7ce2-4287-b6b8-7f9f54908fb2. CANCELAR o anterior 0dadb671…
- 30/11 16h10: 4 stories da inveja (v3) de 6 em 6 horas, sem madrugada — 01/12 13h (e21ef64c…), 01/12 19h05 (caaf2fc2…), 02/12 07h (4a808969…), 02/12 13h (f992c4ad…). Apagar os pedidos de stories antigos da inveja se houver.
- 01/12: 22 prints de depoimento (só o print), de 3 em 3 dias às 12h, de 03/12/2026 a 04/02/2027:
  - 04-raquel1 2026-12-03 "pedido_id":"67393378-5983-4b0c-bd22-7fff84a440c7"
  - 03-sandra1 2026-12-06 "pedido_id":"f889243b-5dd9-459f-8f9f-b720298a3b53"
  - 05-cibele 2026-12-09 "pedido_id":"d5db1198-9f0e-4e28-95ec-482f70add008"
  - 06-ana 2026-12-12 "pedido_id":"e226bdcd-93b2-45f8-a5f2-7f7830c08582"
  - 07-cristina 2026-12-15 "pedido_id":"d140f71f-7391-45c6-887a-5e08f096632c"
  - 08-daniel 2026-12-18 "pedido_id":"5e4edc6a-1bd5-445c-8f71-e107513d8c68"
  - 09-eliaspaz 2026-12-21 "pedido_id":"58207fc4-8732-4ea1-a4e2-b72c400b564d"
  - 10-elisandra 2026-12-24 "pedido_id":"61ddf71b-435e-467e-82aa-18f384963b16"
  - 12-felipe 2026-12-27 "pedido_id":"df5bf42f-1b47-42b9-bace-04ad504a0479"
  - 11-emilia 2026-12-30 "pedido_id":"5c1f7e52-35a3-438c-b607-e5a513f58684"
  - 13-graciele 2027-01-02 "pedido_id":"3044f996-f429-41bb-892e-8f6e0dc338a2"
  - 14-heloisa 2027-01-05 "pedido_id":"75b742a3-d1f8-440b-907e-71881d1996a4"
  - 02-maria-equipe 2027-01-08 "pedido_id":"385c011c-6b68-445b-9810-8f12023959c6"
  - 15-isabel 2027-01-11 "pedido_id":"c902aa27-6592-4f76-a2c8-1a573d5d51d3"
  - 17-mariaf 2027-01-14 "pedido_id":"5620082b-fc8e-4632-a0d1-eca29f0ba132"
  - 18-nelia 2027-01-17 "pedido_id":"d5c4ee26-e4a5-4634-b24b-67762fc8de44"
  - 20-raquel2 2027-01-20 "pedido_id":"320c1a29-9f68-4fd9-9738-7645939a76cc"
  - 21-ridel 2027-01-23 "pedido_id":"dfca2a80-6274-4d84-9624-cdc6d152f487"
  - 22-sandra2 2027-01-26 "pedido_id":"3416f20c-07fc-4b34-a077-aa605606ef89"
  - 23-vinicius 2027-01-29 "pedido_id":"ea7fc69f-5b41-4bbb-9772-cf186c756274"
  - 19-nervosa 2027-02-01 "pedido_id":"22e120bf-daba-44e7-8bd6-732cfee39e2c"
  - 16-mariaduas 2027-02-04 "pedido_id":"463f5d96-4a35-4e0b-8f6c-7c12c6fd77e6"
  EXCLUIR stories de depoimento antigos (com comentário) que ainda estiverem no estúdio.
- 01/12 19h08: carrossel da inveja reenviado (o 2bea245c foi cancelado sem querer) — 01/12 19h30 · b8678a01…; story 'Novo post' 01/12 19h35 · 100a37c3… (o de 19h05, caaf2fc2, fica sobrando).
- 01/12 19h16: inveja reenviada em QUALIDADE ORIGINAL (vídeos puxados por link do GitHub, sem comprimir) — 01/12 19h30 · 055ad817…; cancelar b8678a01… (comprimido).
- 03/12/2026: carrossel 'energias deletérias no lar' DESCARTADO pela responsável; no lugar entra 'padrões repetitivos' (producoes/2026-12-apometria-padroes-repetitivos).
- 03/12: NOVA agenda de depoimentos (WhatsApp + Google intercalados, de 3 em 3 dias, 9h/19h alternado, de 04/12/2026 a 01/03/2027):
  - 2026-12-04 09:00 W 04-raquel1-a-print "pedido_id":"d3c6abdd-140e-492b-8b41-9ab041f8f45f"
  - 2026-12-07 19:00 G google-golden "pedido_id":"ac6141ca-7093-45da-a0af-e69ea219d32b"
  - 2026-12-10 09:00 W 03-sandra1-a-print "pedido_id":"79b0cc5d-65ab-4d07-97eb-8705398cf3ca"
  - 2026-12-13 19:00 W 05-cibele-a-print "pedido_id":"ae280be4-9767-4e24-a836-e44198afaa90"
  - 2026-12-16 09:00 G google-wagner "pedido_id":"8347b72d-08a6-407b-9e31-58dd9f55180d"
  - 2026-12-19 19:00 W 06-ana-a-print "pedido_id":"410b5b67-e7e1-42c8-b3e4-f49c090d63f9"
  - 2026-12-22 09:00 W 07-cristina-a-print "pedido_id":"dcfd49f7-b160-4dc7-8cd0-6be324d14645"
  - 2026-12-25 19:00 G google-otavio "pedido_id":"a14ddd8c-94f3-4255-9935-bf5ae4b8bcef"
  - 2026-12-28 09:00 W 08-daniel-a-print "pedido_id":"b33bbcac-4833-48d1-8c2b-f5db2c2dfd3f"
  - 2026-12-31 19:00 W 09-eliaspaz-a-print "pedido_id":"bc0d8a71-08cf-4a04-81e4-0fef37f02eb1"
  - 2027-01-03 09:00 G google-sandro "pedido_id":"58a6e776-52c9-4ace-b464-0cffbe94bc10"
  - 2027-01-06 19:00 W 10-elisandra-a-print "pedido_id":"dded8082-0316-4bd8-82a2-4f221093c3e9"
  - 2027-01-09 09:00 W 12-felipe-a-print "pedido_id":"fcde528e-c495-4e10-9a2e-93793912a549"
  - 2027-01-12 19:00 G google-patricia "pedido_id":"06b4840c-e66e-4710-a76d-ac0900161efa"
  - 2027-01-15 09:00 W 11-emilia-a-print "pedido_id":"230e9cac-dea8-43cc-bf7a-fdcf684eba41"
  - 2027-01-18 19:00 W 13-graciele-a-print "pedido_id":"16fb5c56-bdee-45b8-87f1-3b4c678a32a7"
  - 2027-01-21 09:00 G google-claudia "pedido_id":"e6891eba-6de1-4207-aba0-1a9d3f7fa2ab"
  - 2027-01-24 19:00 W 14-heloisa-a-print "pedido_id":"e392adb6-5898-4352-82ff-bac32cefacfa"
  - 2027-01-27 09:00 W 02-maria-equipe-a-print "pedido_id":"af9a3b25-9792-4b20-af08-3fdf92b2a3ba"
  - 2027-01-30 19:00 G google-andressa "pedido_id":"acfec626-32a8-44a8-93ea-68d5076fc1c2"
  - 2027-02-02 09:00 W 15-isabel-a-print "pedido_id":"c43c5749-6df2-4902-be32-21548525c114"
  - 2027-02-05 19:00 W 17-mariaf-a-print "pedido_id":"2f4aaf41-d410-4a8e-9fb7-c7e01569626f"
  - 2027-02-08 09:00 G google-deise-1 "pedido_id":"52aa009b-4eff-4a5a-a091-764d131f28f8"
  - 2027-02-08 09:05 G google-deise-2 "pedido_id":"1c2a5e30-9dc9-40ba-ace0-9c42ca3324e9"
  - 2027-02-11 19:00 W 18-nelia-a-print "pedido_id":"6b8fec58-63bf-4094-a30e-506846a9e7ab"
  - 2027-02-14 09:00 W 20-raquel2-a-print "pedido_id":"7aff1a7d-2424-4443-8c49-296d17187578"
  - 2027-02-17 19:00 W 21-ridel-a-print "pedido_id":"402bcd17-f5a5-402e-95e3-3fdcfae05ccf"
  - 2027-02-20 09:00 W 22-sandra2-a-print "pedido_id":"206b2af9-35ca-4318-ad2e-68b3ff3778eb"
  - 2027-02-23 19:00 W 23-vinicius-a-print "pedido_id":"00bf775b-73db-464d-a523-5b1ba529e6d0"
  - 2027-02-26 09:00 W 19-nervosa-a-print "pedido_id":"9afdc6ca-6f20-4a2e-bc1b-0aff4daf4d31"
  - 2027-03-01 19:00 W 16-mariaduas-a-print "pedido_id":"102ecbb9-dbae-421a-a6cb-04925ff31fc6"
  CANCELAR os 22 prints agendados em 01/12 (03/12 a 04/02, às 12h) e quaisquer outros stories de depoimento antigos.
