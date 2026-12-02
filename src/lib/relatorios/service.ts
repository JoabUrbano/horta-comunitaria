import { createClient } from "@/lib/supabase/server";
import type {
  ConsolidadoCanteiroLinha,
  ConsolidadoEspecieLinha,
  ConsolidadoGrupoLinha,
  FiltrosRelatorio,
  FonteDadosRelatorio,
  RelatorioInstitucionalDTO,
} from "@/types/relatorios";

const FILTROS_PADRAO: FiltrosRelatorio = {
  periodo: "historico",
  canteiroId: "todos",
  grupoId: "todos",
};

function normalizarFiltros(filtros?: Partial<FiltrosRelatorio>): FiltrosRelatorio {
  return {
    periodo: filtros?.periodo || FILTROS_PADRAO.periodo,
    canteiroId: filtros?.canteiroId || FILTROS_PADRAO.canteiroId,
    grupoId: filtros?.grupoId || FILTROS_PADRAO.grupoId,
  };
}

function obterRelatorioMock(filtros: FiltrosRelatorio): RelatorioInstitucionalDTO {
  const todasLinhasCanteiro: ConsolidadoCanteiroLinha[] = [
    {
      canteiroId: 1,
      canteiro: "Canteiro A",
      grupoResponsavel: "Grupo Folhosas",
      areaM2: 3.0,
      plantas: 156,
      colheitaKg: null,
      sanidadePercentual: 92.3,
    },
    {
      canteiroId: 2,
      canteiro: "Canteiro B",
      grupoResponsavel: "Grupo Tomates",
      areaM2: 2.5,
      plantas: 130,
      colheitaKg: null,
      sanidadePercentual: 90.0,
    },
    {
      canteiroId: 3,
      canteiro: "Canteiro C",
      grupoResponsavel: "Sem grupo",
      areaM2: 2.0,
      plantas: 78,
      colheitaKg: null,
      sanidadePercentual: 79.5,
    },
    {
      canteiroId: null,
      canteiro: "Sem canteiro / Entorno",
      grupoResponsavel: "—",
      areaM2: null,
      plantas: 156,
      colheitaKg: null,
      sanidadePercentual: 87.8,
    },
  ];

  const linhasCanteiroFiltradas = todasLinhasCanteiro.filter((linha) => {
    if (filtros.canteiroId === "entorno") {
      return linha.canteiroId === null;
    }
    if (filtros.canteiroId !== "todos") {
      return String(linha.canteiroId) === filtros.canteiroId;
    }
    if (filtros.grupoId === "sem-grupo") {
      return linha.grupoResponsavel === "Sem grupo";
    }
    if (filtros.grupoId === "1") {
      return linha.grupoResponsavel === "Grupo Folhosas";
    }
    if (filtros.grupoId === "2") {
      return linha.grupoResponsavel === "Grupo Tomates";
    }
    return true;
  });

  const porEspecie: ConsolidadoEspecieLinha[] = [
    {
      especieId: 1,
      especie: "Alface",
      tipo: "Convencional",
      origem: "Exótica",
      quantidadePlantas: 130,
      sanidadePercentual: 92.3,
      mudasDistribuidas: 32,
    },
    {
      especieId: 2,
      especie: "Tomate",
      tipo: "Convencional",
      origem: "Exótica",
      quantidadePlantas: 104,
      sanidadePercentual: 88.5,
      mudasDistribuidas: 26,
    },
  ];

  const porGrupo: ConsolidadoGrupoLinha[] = [
    {
      grupoId: 1,
      grupo: "Folhosas",
      canteiro: "Canteiro A",
      integrantes: 9,
      plantasSobCuidado: 156,
      sanidadePercentual: 92.3,
    },
    {
      grupoId: 2,
      grupo: "Tomates",
      canteiro: "Canteiro B",
      integrantes: 7,
      plantasSobCuidado: 130,
      sanidadePercentual: 90.0,
    },
  ];

  return {
    metadados: {
      titulo: "Prestação de Contas e Relatórios",
      subtitulo: "Consolidação operacional, produtividade e indicadores institucionais.",
      selo: "Selo: PLS/UFRN",
      avisoDemonstrativo: "Gráficos com valores fictícios • apenas para demonstração",
      fonteAtual: "mock",
      geradoEm: new Date().toISOString(),
    },
    filtrosAtivos: filtros,
    opcoesFiltro: {
      periodos: [
        { valor: "historico", rotulo: "Histórico 2022.2–2025.1" },
        { valor: "2025.1", rotulo: "2025.1" },
        { valor: "2024.2", rotulo: "2024.2" },
      ],
      canteiros: [
        { valor: "todos", rotulo: "Todos + entorno" },
        { valor: "1", rotulo: "Canteiro A" },
        { valor: "2", rotulo: "Canteiro B" },
        { valor: "3", rotulo: "Canteiro C" },
        { valor: "entorno", rotulo: "Fora de canteiros (entorno)" },
      ],
      grupos: [
        { valor: "todos", rotulo: "Todos" },
        { valor: "1", rotulo: "Folhosas" },
        { valor: "2", rotulo: "Tomates" },
        { valor: "sem-grupo", rotulo: "Sem grupo" },
      ],
    },
    kpis: {
      colheitaTotal: {
        valorPrincipal: "114,1 kg",
        subtitulo: "188 retiradas",
        detalheDestaque: "+10,6% vs semestre ant. (fictício)",
        rodapeFonte: "Histórico • método não informado",
      },
      biodiversidadeAtiva: {
        valorPrincipal: "88/143",
        subtitulo: "espécies presentes / inventariadas",
        detalheDestaque: "74 PANC/medicinais • 43 nativas",
        rodapeFonte: "Inventário de campo • histórico",
      },
      mudasDistribuidas: {
        valorPrincipal: "126",
        subtitulo: "unidades • 29 espécies",
        detalheDestaque: "Cultivadas e distribuídas",
        rodapeFonte: "Histórico • Mudas_por_especie",
      },
      sanidadeVegetal: {
        valorPrincipal: "88,5%",
        subtitulo: "460/520 plantas sem praga ativa",
        detalheDestaque: "Exemplo fictício • dados demonstrativos",
        rodapeFonte: "PLANTA + PLANTA_PRAGA",
      },
    },
    producaoSemestral: {
      itens: [
        { semestre: "2022.2", colheitaKg: 12.4, registrosRetirada: 21 },
        { semestre: "2023.1", colheitaKg: 16.8, registrosRetirada: 28 },
        { semestre: "2023.2", colheitaKg: 18.2, registrosRetirada: 31 },
        { semestre: "2024.1", colheitaKg: 20.1, registrosRetirada: 34 },
        { semestre: "2024.2", colheitaKg: 22.6, registrosRetirada: 36 },
        { semestre: "2025.1", colheitaKg: 25.0, registrosRetirada: 38 },
      ],
      totalKg: 114.1,
      totalRegistros: 188,
    },
    cultivoAtivo: {
      totalPlantas: 520,
      emCanteiros: 364,
      entorno: 156,
      distribuicao: [
        { especie: "Alface", quantidade: 130, percentual: 25 },
        { especie: "Tomate", quantidade: 104, percentual: 20 },
        { especie: "Manjericão", quantidade: 52, percentual: 10 },
        { especie: "Outras", quantidade: 234, percentual: 45 },
      ],
    },
    porPartePlanta: [
      { categoria: "Folha", pesoKg: 42.5 },
      { categoria: "Fruto", pesoKg: 31.8 },
      { categoria: "Flor", pesoKg: 8.6 },
      { categoria: "Raiz", pesoKg: 7.4 },
      { categoria: "Talos", pesoKg: 6.2 },
      { categoria: "Rizoma", pesoKg: 5.1 },
      { categoria: "Galho", pesoKg: 4.6 },
      { categoria: "Semente", pesoKg: 3.9 },
      { categoria: "Muda", pesoKg: 4.0 },
    ],
    porDestino: [
      { categoria: "Consumo próprio", pesoKg: 38.5 },
      { categoria: "Mudinha", pesoKg: 21.2 },
      { categoria: "Horta doméstica", pesoKg: 15.4 },
      { categoria: "Horta institucional", pesoKg: 11.6 },
      { categoria: "Laboratório DNUT", pesoKg: 9.8 },
      { categoria: "Pesquisa", pesoKg: 7.2 },
      { categoria: "Teste de receita", pesoKg: 6.1 },
      { categoria: "Demonstração", pesoKg: 4.3 },
    ],
    topEspeciesRetiradas: {
      itens: [
        { especie: "Alface", retiradas: 48, mudas: 32 },
        { especie: "Tomate", retiradas: 39, mudas: 26 },
        { especie: "Manjericão", retiradas: 27, mudas: 20 },
        { especie: "Ora-pro-nóbis", retiradas: 22, mudas: 18 },
        { especie: "Couve", retiradas: 18, mudas: 14 },
      ],
      outrasRetiradas: 34,
      outrasMudas: 16,
      totalRetiradas: 188,
      totalMudas: 126,
      totalEspecies: 29,
    },
    manejoFitossanitario: {
      pragas: [
        { praga: "Pulgões", ativas: 30, resolvidas: 72 },
        { praga: "Lagartas", ativas: 18, resolvidas: 42 },
        { praga: "Cochonilhas", ativas: 12, resolvidas: 26 },
      ],
      totalAtivas: 60,
      totalResolvidas: 140,
      totalTratadas: 160,
      totalMonitoradas: 40,
      eficaciaPastas: [
        { pasta: "Alho e pimenta", resolvidas: 72, tratadas: 80, percentualEficacia: 90.0 },
        { pasta: "Neem", resolvidas: 43, tratadas: 50, percentualEficacia: 86.0 },
        { pasta: "Sabão neutro", resolvidas: 25, tratadas: 30, percentualEficacia: 83.3 },
      ],
    },
    engajamentoZeladoria: {
      grupos: [
        { grupoId: 1, grupo: "Folhosas", integrantes: 9, canteiros: 1 },
        { grupoId: 2, grupo: "Tomates", integrantes: 7, canteiros: 1 },
      ],
      canteirosSemResponsavel: ["Canteiro C"],
      totalIntegrantes: 16,
    },
    consolidado: {
      porCanteiro: linhasCanteiroFiltradas,
      porEspecie,
      porGrupo,
    },
  };
}

async function obterRelatorioSupabase(
  filtros: FiltrosRelatorio,
  incluirFallbackHistorico: boolean
): Promise<RelatorioInstitucionalDTO> {
  const baseMock = obterRelatorioMock(filtros);
  const supabase = await createClient();

  const [
    especiesRes,
    canteirosRes,
    gruposRes,
    grupoPessoaRes,
    plantasRes,
    pragasRes,
    plantaPragaRes,
    pastasRes,
    aplicacaoPlantaRes,
  ] = await Promise.all([
    supabase.from("especie").select("id, nome_popular"),
    supabase.from("canteiro").select("id, nome, comprimento_m, largura_m"),
    supabase.from("grupo").select("id, nome, canteiro_id"),
    supabase.from("grupo_pessoa").select("grupo_id, pessoa_id"),
    supabase.from("planta").select("id, especie_id, canteiro_id, status"),
    supabase.from("praga").select("id, nome"),
    supabase.from("planta_praga").select("id, planta_id, praga_id, data_resolucao"),
    supabase.from("pasta").select("id, nome"),
    supabase.from("aplicacao_planta").select("aplicacao_id, planta_praga_id, aplicacao_pasta(pasta_id)"),
  ]);

  const especies = especiesRes.data ?? [];
  const canteiros = canteirosRes.data ?? [];
  const grupos = gruposRes.data ?? [];
  const grupoPessoas = grupoPessoaRes.data ?? [];
  const plantas = (plantasRes.data ?? []).filter((p) => p.status === "ativa");
  const pragas = pragasRes.data ?? [];
  const plantaPragas = plantaPragaRes.data ?? [];
  const pastas = pastasRes.data ?? [];
  const aplicacoesPlanta = aplicacaoPlantaRes.data ?? [];

  const plantasComPragaAtiva = new Set(
    plantaPragas.filter((pp) => pp.data_resolucao === null).map((pp) => pp.planta_id)
  );

  const totalPlantas = plantas.length;
  const plantasSaudaveis = plantas.filter((p) => !plantasComPragaAtiva.has(p.id)).length;
  const sanidadeGeral = totalPlantas > 0 ? Number(((plantasSaudaveis / totalPlantas) * 100).toFixed(1)) : 100;

  const especiesPresentes = new Set(plantas.map((p) => p.especie_id)).size;
  const emCanteiros = plantas.filter((p) => p.canteiro_id !== null).length;
  const entorno = plantas.filter((p) => p.canteiro_id === null).length;

  const contagemPorEspecie = new Map<number, number>();
  for (const planta of plantas) {
    contagemPorEspecie.set(planta.especie_id, (contagemPorEspecie.get(planta.especie_id) ?? 0) + 1);
  }

  const distribuicaoOrdenada = especies
    .map((e) => {
      const qtd = contagemPorEspecie.get(e.id) ?? 0;
      return {
        especie: e.nome_popular,
        quantidade: qtd,
        percentual: totalPlantas > 0 ? Math.round((qtd / totalPlantas) * 100) : 0,
      };
    })
    .filter((item) => item.quantidade > 0)
    .sort((a, b) => b.quantidade - a.quantidade);

  const top3Especies = distribuicaoOrdenada.slice(0, 3);
  const qtdTop3 = top3Especies.reduce((acc, item) => acc + item.quantidade, 0);
  const qtdOutras = totalPlantas - qtdTop3;
  const distribuicaoCultivo =
    qtdOutras > 0
      ? [
          ...top3Especies,
          {
            especie: "Outras",
            quantidade: qtdOutras,
            percentual: totalPlantas > 0 ? Math.round((qtdOutras / totalPlantas) * 100) : 0,
          },
        ]
      : top3Especies;

  const grupoPorCanteiro = new Map<number, { id: number; nome: string }>();
  for (const grupo of grupos) {
    if (grupo.canteiro_id !== null) {
      grupoPorCanteiro.set(grupo.canteiro_id, { id: grupo.id, nome: grupo.nome });
    }
  }

  const porCanteiro: ConsolidadoCanteiroLinha[] = canteiros.map((c) => {
    const plantasCanteiro = plantas.filter((p) => p.canteiro_id === c.id);
    const saudaveis = plantasCanteiro.filter((p) => !plantasComPragaAtiva.has(p.id)).length;
    const grupo = grupoPorCanteiro.get(c.id);
    const areaM2 =
      c.comprimento_m !== null && c.largura_m !== null
        ? Number((Number(c.comprimento_m) * Number(c.largura_m)).toFixed(2))
        : null;

    return {
      canteiroId: c.id,
      canteiro: c.nome,
      grupoResponsavel: grupo ? grupo.nome : "Sem grupo",
      areaM2,
      plantas: plantasCanteiro.length,
      colheitaKg: null,
      sanidadePercentual:
        plantasCanteiro.length > 0 ? Number(((saudaveis / plantasCanteiro.length) * 100).toFixed(1)) : 100,
    };
  });

  const plantasEntorno = plantas.filter((p) => p.canteiro_id === null);
  const saudaveisEntorno = plantasEntorno.filter((p) => !plantasComPragaAtiva.has(p.id)).length;
  porCanteiro.push({
    canteiroId: null,
    canteiro: "Sem canteiro / Entorno",
    grupoResponsavel: "—",
    areaM2: null,
    plantas: plantasEntorno.length,
    colheitaKg: null,
    sanidadePercentual:
      plantasEntorno.length > 0 ? Number(((saudaveisEntorno / plantasEntorno.length) * 100).toFixed(1)) : 100,
  });

  const porEspecie: ConsolidadoEspecieLinha[] = especies.map((e) => {
    const plantasEspecie = plantas.filter((p) => p.especie_id === e.id);
    const saudaveis = plantasEspecie.filter((p) => !plantasComPragaAtiva.has(p.id)).length;
    return {
      especieId: e.id,
      especie: e.nome_popular,
      tipo: "—",
      origem: "—",
      quantidadePlantas: plantasEspecie.length,
      sanidadePercentual:
        plantasEspecie.length > 0 ? Number(((saudaveis / plantasEspecie.length) * 100).toFixed(1)) : 100,
      mudasDistribuidas: null,
    };
  });

  const integrantesPorGrupo = new Map<number, number>();
  const pessoasUnicas = new Set<number>();
  for (const gp of grupoPessoas) {
    integrantesPorGrupo.set(gp.grupo_id, (integrantesPorGrupo.get(gp.grupo_id) ?? 0) + 1);
    pessoasUnicas.add(gp.pessoa_id);
  }

  const porGrupo: ConsolidadoGrupoLinha[] = grupos.map((g) => {
    const canteiro = canteiros.find((c) => c.id === g.canteiro_id);
    const plantasGrupo = g.canteiro_id ? plantas.filter((p) => p.canteiro_id === g.canteiro_id) : [];
    const saudaveis = plantasGrupo.filter((p) => !plantasComPragaAtiva.has(p.id)).length;

    return {
      grupoId: g.id,
      grupo: g.nome,
      canteiro: canteiro ? canteiro.nome : "(sem canteiro)",
      integrantes: integrantesPorGrupo.get(g.id) ?? 0,
      plantasSobCuidado: plantasGrupo.length,
      sanidadePercentual:
        plantasGrupo.length > 0 ? Number(((saudaveis / plantasGrupo.length) * 100).toFixed(1)) : 100,
    };
  });

  const pragasResumo = pragas.map((pr) => {
    const ocorrencias = plantaPragas.filter((pp) => pp.praga_id === pr.id);
    return {
      praga: pr.nome,
      ativas: ocorrencias.filter((o) => o.data_resolucao === null).length,
      resolvidas: ocorrencias.filter((o) => o.data_resolucao !== null).length,
    };
  });

  const infestacaoPorId = new Map(plantaPragas.map((pp) => [pp.id, pp]));
  const statsPasta = new Map<number, { tratadas: number; resolvidas: number }>();

  for (const reg of aplicacoesPlanta) {
    if (!reg.planta_praga_id) continue;
    const pastaObj = Array.isArray(reg.aplicacao_pasta) ? reg.aplicacao_pasta[0] : reg.aplicacao_pasta;
    const pastaId = pastaObj?.pasta_id;
    if (!pastaId) continue;

    const atual = statsPasta.get(pastaId) ?? { tratadas: 0, resolvidas: 0 };
    atual.tratadas += 1;
    const infestacao = infestacaoPorId.get(reg.planta_praga_id);
    if (infestacao && infestacao.data_resolucao !== null) {
      atual.resolvidas += 1;
    }
    statsPasta.set(pastaId, atual);
  }

  const eficaciaPastas = pastas
    .map((pa) => {
      const st = statsPasta.get(pa.id) ?? { tratadas: 0, resolvidas: 0 };
      return {
        pasta: pa.nome,
        resolvidas: st.resolvidas,
        tratadas: st.tratadas,
        percentualEficacia: st.tratadas > 0 ? Number(((st.resolvidas / st.tratadas) * 100).toFixed(1)) : 0,
      };
    })
    .filter((item) => item.tratadas > 0)
    .sort((a, b) => b.percentualEficacia - a.percentualEficacia);

  const canteirosSemResponsavel = canteiros
    .filter((c) => !grupoPorCanteiro.has(c.id))
    .map((c) => c.nome);

  const totalAtivas = pragasResumo.reduce((acc, p) => acc + p.ativas, 0);
  const totalResolvidas = pragasResumo.reduce((acc, p) => acc + p.resolvidas, 0);
  const totalTratadas = eficaciaPastas.reduce((acc, p) => acc + p.tratadas, 0);

  return {
    ...baseMock,
    metadados: {
      ...baseMock.metadados,
      avisoDemonstrativo: incluirFallbackHistorico
        ? "Indicadores operacionais do Supabase • séries históricas demonstrativas"
        : "Dados consolidados diretamente do banco institucional",
      fonteAtual: incluirFallbackHistorico ? "hibrido" : "supabase",
      geradoEm: new Date().toISOString(),
    },
    opcoesFiltro: {
      periodos: baseMock.opcoesFiltro.periodos,
      canteiros: [
        { valor: "todos", rotulo: "Todos + entorno" },
        ...canteiros.map((c) => ({ valor: String(c.id), rotulo: c.nome })),
        { valor: "entorno", rotulo: "Fora de canteiros (entorno)" },
      ],
      grupos: [
        { valor: "todos", rotulo: "Todos" },
        ...grupos.map((g) => ({ valor: String(g.id), rotulo: g.nome })),
        { valor: "sem-grupo", rotulo: "Sem grupo" },
      ],
    },
    kpis: {
      colheitaTotal: incluirFallbackHistorico
        ? baseMock.kpis.colheitaTotal
        : {
            valorPrincipal: "—",
            subtitulo: "Sem registros no banco V1",
            detalheDestaque: "Aguardando módulo de colheita",
            rodapeFonte: "Schema V1",
          },
      biodiversidadeAtiva: {
        valorPrincipal: `${especiesPresentes}/${especies.length}`,
        subtitulo: "espécies presentes / catalogadas",
        detalheDestaque: `${emCanteiros} plantas em canteiros • ${entorno} no entorno`,
        rodapeFonte: "ESPECIE + PLANTA",
      },
      mudasDistribuidas: incluirFallbackHistorico
        ? baseMock.kpis.mudasDistribuidas
        : {
            valorPrincipal: "—",
            subtitulo: "Sem registros no banco V1",
            detalheDestaque: "Aguardando módulo de mudas",
            rodapeFonte: "Schema V1",
          },
      sanidadeVegetal: {
        valorPrincipal: `${String(sanidadeGeral).replace(".", ",")}%`,
        subtitulo: `${plantasSaudaveis}/${totalPlantas} plantas sem praga ativa`,
        detalheDestaque: "Cálculo em tempo real",
        rodapeFonte: "PLANTA + PLANTA_PRAGA",
      },
    },
    cultivoAtivo: {
      totalPlantas,
      emCanteiros,
      entorno,
      distribuicao: distribuicaoCultivo,
    },
    manejoFitossanitario: {
      pragas: pragasResumo,
      totalAtivas,
      totalResolvidas,
      totalTratadas,
      totalMonitoradas: Math.max(0, totalAtivas + totalResolvidas - totalTratadas),
      eficaciaPastas,
    },
    engajamentoZeladoria: {
      grupos: grupos.map((g) => ({
        grupoId: g.id,
        grupo: g.nome,
        integrantes: integrantesPorGrupo.get(g.id) ?? 0,
        canteiros: g.canteiro_id ? 1 : 0,
      })),
      canteirosSemResponsavel,
      totalIntegrantes: pessoasUnicas.size,
    },
    consolidado: {
      porCanteiro,
      porEspecie,
      porGrupo,
    },
  };
}

export async function obterRelatorioInstitucional(
  filtrosParciais?: Partial<FiltrosRelatorio>,
  fonte: FonteDadosRelatorio = "mock"
): Promise<RelatorioInstitucionalDTO> {
  const filtros = normalizarFiltros(filtrosParciais);

  if (fonte === "mock") {
    return obterRelatorioMock(filtros);
  }

  return obterRelatorioSupabase(filtros, fonte === "hibrido");
}