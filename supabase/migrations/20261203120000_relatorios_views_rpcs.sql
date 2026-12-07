-- ============================================================================
-- Migration: Views e RPC de indicadores institucionais (Schema V1 / Grupo 1)
-- ============================================================================

-- 1. Sanidade Vegetal e pragas ativas por espécie (Queries 1 e 2 do README.md)
CREATE OR REPLACE VIEW public.vw_relatorio_sanidade_especie
WITH (security_invoker = true) AS
SELECT
  e.id AS especie_id,
  e.nome_popular AS especie,
  COUNT(DISTINCT pl.id) AS total_plantas,
  COUNT(DISTINCT CASE WHEN pp.id IS NOT NULL THEN pl.id END) AS plantas_com_praga,
  COUNT(DISTINCT CASE WHEN pp.id IS NULL THEN pl.id END) AS plantas_saudaveis,
  COALESCE(
    ROUND(
      (
        100.0 * COUNT(DISTINCT CASE WHEN pp.id IS NULL THEN pl.id END)
        / NULLIF(COUNT(DISTINCT pl.id), 0)
      )::numeric,
      1
    ),
    0
  ) AS sanidade_percentual
FROM public.especie e
JOIN public.planta pl
  ON pl.especie_id = e.id
 AND pl.status = 'ativa'
LEFT JOIN public.planta_praga pp
  ON pp.planta_id = pl.id
 AND pp.data_resolucao IS NULL
GROUP BY e.id, e.nome_popular
ORDER BY total_plantas DESC, e.nome_popular ASC;

-- 2. Cultivo Ativo por Espécie e Ambiente: canteiro vs. entorno (Query 4 do README.md)
CREATE OR REPLACE VIEW public.vw_relatorio_cultivo_ativo
WITH (security_invoker = true) AS
SELECT
  c.id AS canteiro_id,
  COALESCE(c.nome, 'Sem canteiro / Entorno') AS canteiro,
  CASE
    WHEN pl.canteiro_id IS NULL THEN 'entorno'
    ELSE 'canteiro'
  END AS ambiente,
  e.id AS especie_id,
  e.nome_popular AS especie,
  COUNT(pl.id) AS quantidade
FROM public.planta pl
JOIN public.especie e
  ON e.id = pl.especie_id
LEFT JOIN public.canteiro c
  ON c.id = pl.canteiro_id
WHERE pl.status = 'ativa'
GROUP BY c.id, c.nome, pl.canteiro_id, e.id, e.nome_popular
ORDER BY canteiro ASC, quantidade DESC, e.nome_popular ASC;

-- 3. Manejo Fitossanitário: ranking de pragas ativas x resolvidas (Queries 1 e 11 do README.md)
CREATE OR REPLACE VIEW public.vw_relatorio_manejo_pragas
WITH (security_invoker = true) AS
SELECT
  pr.id AS praga_id,
  pr.nome AS praga,
  COUNT(pp.id) FILTER (WHERE pp.data_resolucao IS NULL) AS ativas,
  COUNT(pp.id) FILTER (WHERE pp.data_resolucao IS NOT NULL) AS resolvidas,
  COUNT(pp.id) AS ocorrencias,
  COUNT(DISTINCT pp.planta_id) AS plantas_distintas
FROM public.praga pr
LEFT JOIN public.planta_praga pp
  ON pp.praga_id = pr.id
GROUP BY pr.id, pr.nome
ORDER BY ocorrencias DESC, pr.nome ASC;

-- 4. Manejo Fitossanitário: eficácia por pasta aplicada (Query 8 do README.md)
CREATE OR REPLACE VIEW public.vw_relatorio_eficacia_pastas
WITH (security_invoker = true) AS
SELECT
  pa.id AS pasta_id,
  pa.nome AS pasta,
  COUNT(*) AS tratamentos,
  COUNT(pp.data_resolucao) AS infestacoes_resolvidas,
  COALESCE(
    ROUND(
      (100.0 * COUNT(pp.data_resolucao) / NULLIF(COUNT(*), 0))::numeric,
      1
    ),
    0
  ) AS percentual_eficacia
FROM public.aplicacao_planta apl
JOIN public.aplicacao_pasta ap
  ON ap.id = apl.aplicacao_id
JOIN public.pasta pa
  ON pa.id = ap.pasta_id
JOIN public.planta_praga pp
  ON pp.id = apl.planta_praga_id
GROUP BY pa.id, pa.nome
ORDER BY percentual_eficacia DESC, pa.nome ASC;

-- 5. Engajamento e Zeladoria: integrantes e canteiro por grupo sem PII (Query 12 do README.md)
CREATE OR REPLACE VIEW public.vw_relatorio_zeladoria_grupos
WITH (security_invoker = true) AS
SELECT
  g.id AS grupo_id,
  g.nome AS grupo,
  c.id AS canteiro_id,
  COALESCE(c.nome, '(sem canteiro)') AS canteiro,
  COUNT(DISTINCT gp.pessoa_id) AS integrantes
FROM public.grupo g
LEFT JOIN public.canteiro c
  ON c.id = g.canteiro_id
LEFT JOIN public.grupo_pessoa gp
  ON gp.grupo_id = g.id
GROUP BY g.id, g.nome, c.id, c.nome
ORDER BY integrantes DESC, g.nome ASC;

-- 6. Engajamento e Zeladoria: canteiros sem grupo responsável (Query 14 do README.md)
CREATE OR REPLACE VIEW public.vw_relatorio_canteiros_sem_grupo
WITH (security_invoker = true) AS
SELECT
  c.id AS canteiro_id,
  c.nome AS canteiro
FROM public.canteiro c
LEFT JOIN public.grupo g
  ON g.canteiro_id = c.id
WHERE g.id IS NULL
ORDER BY c.nome ASC;

-- ============================================================================
-- RPC parametrizada para consumo reativo pela tela /relatorios
-- ============================================================================
CREATE OR REPLACE FUNCTION public.obter_indicadores_relatorio_v1(
  p_data_inicio date DEFAULT NULL,
  p_data_fim date DEFAULT NULL,
  p_canteiro_filtro text DEFAULT 'todos',
  p_grupo_filtro text DEFAULT 'todos'
)
RETURNS jsonb
LANGUAGE sql
STABLE
SECURITY INVOKER
SET search_path = public
AS $$
WITH canteiros_filtrados AS (
  SELECT
    c.id,
    c.nome,
    c.comprimento_m,
    c.largura_m,
    g.id AS grupo_id,
    g.nome AS grupo_nome
  FROM public.canteiro c
  LEFT JOIN public.grupo g
    ON g.canteiro_id = c.id
  WHERE p_canteiro_filtro <> 'entorno'
    AND (p_canteiro_filtro = 'todos' OR c.id::text = p_canteiro_filtro)
    AND (
      p_grupo_filtro = 'todos'
      OR (p_grupo_filtro = 'sem-grupo' AND g.id IS NULL)
      OR (p_grupo_filtro <> 'sem-grupo' AND g.id::text = p_grupo_filtro)
    )
),
incluir_entorno AS (
  SELECT (
    p_canteiro_filtro IN ('todos', 'entorno')
    AND p_grupo_filtro = 'todos'
  ) AS ativo
),
plantas_filtradas AS (
  SELECT
    pl.id,
    pl.especie_id,
    pl.canteiro_id
  FROM public.planta pl
  CROSS JOIN incluir_entorno ie
  WHERE pl.status = 'ativa'
    AND (
      (pl.canteiro_id IS NULL AND ie.ativo)
      OR pl.canteiro_id IN (SELECT id FROM canteiros_filtrados)
    )
),
pragas_filtradas AS (
  SELECT
    pp.id,
    pp.planta_id,
    pp.praga_id,
    pp.data_observacao,
    pp.data_resolucao
  FROM public.planta_praga pp
  JOIN plantas_filtradas pf
    ON pf.id = pp.planta_id
  WHERE (p_data_inicio IS NULL OR pp.data_observacao >= p_data_inicio)
    AND (p_data_fim IS NULL OR pp.data_observacao <= p_data_fim)
),
aplicacoes_filtradas AS (
  SELECT
    apl.aplicacao_id,
    apl.planta_id,
    apl.planta_praga_id,
    ap.pasta_id
  FROM public.aplicacao_planta apl
  JOIN public.aplicacao_pasta ap
    ON ap.id = apl.aplicacao_id
  JOIN plantas_filtradas pf
    ON pf.id = apl.planta_id
  WHERE (p_data_inicio IS NULL OR ap.data_aplicacao >= p_data_inicio)
    AND (p_data_fim IS NULL OR ap.data_aplicacao <= p_data_fim)
),
plantas_com_praga_ativa AS (
  SELECT DISTINCT planta_id
  FROM pragas_filtradas
  WHERE data_resolucao IS NULL
),
grupos_filtrados AS (
  SELECT
    g.id,
    g.nome,
    g.canteiro_id
  FROM public.grupo g
  WHERE p_grupo_filtro <> 'sem-grupo'
    AND (p_grupo_filtro = 'todos' OR g.id::text = p_grupo_filtro)
    AND p_canteiro_filtro <> 'entorno'
    AND (p_canteiro_filtro = 'todos' OR COALESCE(g.canteiro_id::text, '') = p_canteiro_filtro)
),
resumo_sanidade AS (
  SELECT
    COUNT(*)::int AS total_plantas,
    COUNT(*) FILTER (WHERE pcpa.planta_id IS NULL)::int AS plantas_saudaveis,
    COUNT(DISTINCT pf.especie_id)::int AS especies_presentes,
    COUNT(*) FILTER (WHERE pf.canteiro_id IS NOT NULL)::int AS em_canteiros,
    COUNT(*) FILTER (WHERE pf.canteiro_id IS NULL)::int AS entorno
  FROM plantas_filtradas pf
  LEFT JOIN plantas_com_praga_ativa pcpa
    ON pcpa.planta_id = pf.id
),
distribuicao_especie AS (
  SELECT
    e.id AS especie_id,
    e.nome_popular AS especie,
    COUNT(pf.id)::int AS quantidade,
    COUNT(pf.id) FILTER (WHERE pcpa.planta_id IS NULL)::int AS saudaveis
  FROM public.especie e
  JOIN plantas_filtradas pf
    ON pf.especie_id = e.id
  LEFT JOIN plantas_com_praga_ativa pcpa
    ON pcpa.planta_id = pf.id
  GROUP BY e.id, e.nome_popular
  ORDER BY quantidade DESC, e.nome_popular ASC
),
resumo_pragas AS (
  SELECT
    pr.nome AS praga,
    COUNT(pf.id) FILTER (WHERE pf.data_resolucao IS NULL)::int AS ativas,
    COUNT(pf.id) FILTER (WHERE pf.data_resolucao IS NOT NULL)::int AS resolvidas
  FROM public.praga pr
  LEFT JOIN pragas_filtradas pf
    ON pf.praga_id = pr.id
  GROUP BY pr.id, pr.nome
  ORDER BY (COUNT(pf.id)) DESC, pr.nome ASC
),
resumo_pastas AS (
  SELECT
    pa.nome AS pasta,
    COUNT(*)::int AS tratadas,
    COUNT(pp.data_resolucao)::int AS resolvidas,
    COALESCE(
      ROUND((100.0 * COUNT(pp.data_resolucao) / NULLIF(COUNT(*), 0))::numeric, 1),
      0
    ) AS percentual_eficacia
  FROM aplicacoes_filtradas af
  JOIN public.pasta pa
    ON pa.id = af.pasta_id
  JOIN pragas_filtradas pp
    ON pp.id = af.planta_praga_id
  GROUP BY pa.id, pa.nome
  HAVING COUNT(*) > 0
  ORDER BY percentual_eficacia DESC, pa.nome ASC
),
resumo_grupos AS (
  SELECT
    gf.id AS grupo_id,
    gf.nome AS grupo,
    COALESCE(c.nome, '(sem canteiro)') AS canteiro,
    CASE WHEN gf.canteiro_id IS NOT NULL THEN 1 ELSE 0 END AS canteiros,
    COUNT(DISTINCT gp.pessoa_id)::int AS integrantes,
    COUNT(DISTINCT pf.id)::int AS plantas_sob_cuidado,
    COUNT(DISTINCT pf.id) FILTER (WHERE pcpa.planta_id IS NULL)::int AS saudaveis
  FROM grupos_filtrados gf
  LEFT JOIN public.canteiro c
    ON c.id = gf.canteiro_id
  LEFT JOIN public.grupo_pessoa gp
    ON gp.grupo_id = gf.id
  LEFT JOIN plantas_filtradas pf
    ON pf.canteiro_id = gf.canteiro_id
  LEFT JOIN plantas_com_praga_ativa pcpa
    ON pcpa.planta_id = pf.id
  GROUP BY gf.id, gf.nome, c.nome, gf.canteiro_id
  ORDER BY integrantes DESC, gf.nome ASC
),
linhas_canteiro AS (
  SELECT
    cf.id AS canteiro_id,
    cf.nome AS canteiro,
    COALESCE(cf.grupo_nome, 'Sem grupo') AS grupo_responsavel,
    CASE
      WHEN cf.comprimento_m IS NOT NULL AND cf.largura_m IS NOT NULL
        THEN ROUND((cf.comprimento_m * cf.largura_m)::numeric, 2)
      ELSE NULL
    END AS area_m2,
    COUNT(pf.id)::int AS plantas,
    COALESCE(
      ROUND(
        (
          100.0 * COUNT(pf.id) FILTER (WHERE pcpa.planta_id IS NULL)
          / NULLIF(COUNT(pf.id), 0)
        )::numeric,
        1
      ),
      0
    ) AS sanidade_percentual,
    cf.id AS ordem
  FROM canteiros_filtrados cf
  LEFT JOIN plantas_filtradas pf
    ON pf.canteiro_id = cf.id
  LEFT JOIN plantas_com_praga_ativa pcpa
    ON pcpa.planta_id = pf.id
  GROUP BY cf.id, cf.nome, cf.grupo_nome, cf.comprimento_m, cf.largura_m

  UNION ALL

  SELECT
    NULL::bigint AS canteiro_id,
    'Sem canteiro / Entorno' AS canteiro,
    '—' AS grupo_responsavel,
    NULL::numeric AS area_m2,
    COUNT(pf.id)::int AS plantas,
    COALESCE(
      ROUND(
        (
          100.0 * COUNT(pf.id) FILTER (WHERE pcpa.planta_id IS NULL)
          / NULLIF(COUNT(pf.id), 0)
        )::numeric,
        1
      ),
      0
    ) AS sanidade_percentual,
    999999999::bigint AS ordem
  FROM incluir_entorno ie
  JOIN plantas_filtradas pf
    ON pf.canteiro_id IS NULL
  LEFT JOIN plantas_com_praga_ativa pcpa
    ON pcpa.planta_id = pf.id
  WHERE ie.ativo
)
SELECT jsonb_build_object(
  'opcoesFiltro', jsonb_build_object(
    'canteiros', COALESCE(
      (
        SELECT jsonb_agg(
          jsonb_build_object('valor', c.id::text, 'rotulo', c.nome)
          ORDER BY c.nome ASC
        )
        FROM public.canteiro c
      ),
      '[]'::jsonb
    ),
    'grupos', COALESCE(
      (
        SELECT jsonb_agg(
          jsonb_build_object('valor', g.id::text, 'rotulo', g.nome)
          ORDER BY g.nome ASC
        )
        FROM public.grupo g
      ),
      '[]'::jsonb
    )
  ),
  'sanidade', jsonb_build_object(
    'totalPlantas', rs.total_plantas,
    'plantasSaudaveis', rs.plantas_saudaveis,
    'sanidadeGeral', COALESCE(
      ROUND((100.0 * rs.plantas_saudaveis / NULLIF(rs.total_plantas, 0))::numeric, 1),
      0
    ),
    'especiesPresentes', rs.especies_presentes,
    'totalEspeciesCatalogadas', (SELECT COUNT(*)::int FROM public.especie),
    'emCanteiros', rs.em_canteiros,
    'entorno', rs.entorno
  ),
  'distribuicaoEspecies', COALESCE(
    (
      SELECT jsonb_agg(
        jsonb_build_object(
          'especieId', de.especie_id,
          'especie', de.especie,
          'quantidade', de.quantidade,
          'saudaveis', de.saudaveis
        )
        ORDER BY de.quantidade DESC, de.especie ASC
      )
      FROM distribuicao_especie de
    ),
    '[]'::jsonb
  ),
  'manejoFitossanitario', jsonb_build_object(
    'pragas', COALESCE(
      (
        SELECT jsonb_agg(
          jsonb_build_object(
            'praga', rp.praga,
            'ativas', rp.ativas,
            'resolvidas', rp.resolvidas
          )
        )
        FROM resumo_pragas rp
      ),
      '[]'::jsonb
    ),
    'totalAtivas', COALESCE((SELECT SUM(ativas)::int FROM resumo_pragas), 0),
    'totalResolvidas', COALESCE((SELECT SUM(resolvidas)::int FROM resumo_pragas), 0),
    'totalTratadas', COALESCE((SELECT SUM(tratadas)::int FROM resumo_pastas), 0),
    'totalMonitoradas', GREATEST(
      0,
      COALESCE((SELECT SUM(ativas + resolvidas)::int FROM resumo_pragas), 0)
      - COALESCE((SELECT SUM(tratadas)::int FROM resumo_pastas), 0)
    ),
    'eficaciaPastas', COALESCE(
      (
        SELECT jsonb_agg(
          jsonb_build_object(
            'pasta', rpa.pasta,
            'resolvidas', rpa.resolvidas,
            'tratadas', rpa.tratadas,
            'percentualEficacia', rpa.percentual_eficacia
          )
        )
        FROM resumo_pastas rpa
      ),
      '[]'::jsonb
    )
  ),
  'engajamentoZeladoria', jsonb_build_object(
    'grupos', COALESCE(
      (
        SELECT jsonb_agg(
          jsonb_build_object(
            'grupoId', rg.grupo_id,
            'grupo', rg.grupo,
            'integrantes', rg.integrantes,
            'canteiros', rg.canteiros
          )
        )
        FROM resumo_grupos rg
      ),
      '[]'::jsonb
    ),
    'canteirosSemResponsavel', COALESCE(
      (
        SELECT jsonb_agg(cf.nome ORDER BY cf.nome ASC)
        FROM canteiros_filtrados cf
        WHERE cf.grupo_id IS NULL
      ),
      '[]'::jsonb
    ),
    'totalIntegrantes', COALESCE(
      (
        SELECT COUNT(DISTINCT gp.pessoa_id)::int
        FROM public.grupo_pessoa gp
        JOIN grupos_filtrados gf
          ON gf.id = gp.grupo_id
      ),
      0
    )
  ),
  'consolidado', jsonb_build_object(
    'porCanteiro', COALESCE(
      (
        SELECT jsonb_agg(
          jsonb_build_object(
            'canteiroId', lc.canteiro_id,
            'canteiro', lc.canteiro,
            'grupoResponsavel', lc.grupo_responsavel,
            'areaM2', lc.area_m2,
            'plantas', lc.plantas,
            'colheitaKg', NULL,
            'sanidadePercentual', lc.sanidade_percentual
          )
          ORDER BY lc.ordem ASC
        )
        FROM linhas_canteiro lc
      ),
      '[]'::jsonb
    ),
    'porEspecie', COALESCE(
      (
        SELECT jsonb_agg(
          jsonb_build_object(
            'especieId', de.especie_id,
            'especie', de.especie,
            'tipo', '—',
            'origem', '—',
            'quantidadePlantas', de.quantidade,
            'sanidadePercentual', COALESCE(
              ROUND((100.0 * de.saudaveis / NULLIF(de.quantidade, 0))::numeric, 1),
              0
            ),
            'mudasDistribuidas', NULL
          )
          ORDER BY de.quantidade DESC, de.especie ASC
        )
        FROM distribuicao_especie de
      ),
      '[]'::jsonb
    ),
    'porGrupo', COALESCE(
      (
        SELECT jsonb_agg(
          jsonb_build_object(
            'grupoId', rg.grupo_id,
            'grupo', rg.grupo,
            'canteiro', rg.canteiro,
            'integrantes', rg.integrantes,
            'plantasSobCuidado', rg.plantas_sob_cuidado,
            'sanidadePercentual', COALESCE(
              ROUND((100.0 * rg.saudaveis / NULLIF(rg.plantas_sob_cuidado, 0))::numeric, 1),
              0
            )
          )
        )
        FROM resumo_grupos rg
      ),
      '[]'::jsonb
    )
  )
)
FROM resumo_sanidade rs;
$$;

REVOKE ALL ON FUNCTION public.obter_indicadores_relatorio_v1(date, date, text, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.obter_indicadores_relatorio_v1(date, date, text, text) TO authenticated;