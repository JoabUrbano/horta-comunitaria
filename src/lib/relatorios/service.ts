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

function intervaloDoPeriodo(periodo: string): { inicio: string; fim: string } | null {
  const match = /^(\d{4})\.(1|2)$/.exec(periodo);
  if (!match) return null;

  const ano = match[1];
  const semestre = match[2];
  return semestre === "1"
    ? { inicio: `${ano}-01-01`, fim: `${ano}-06-30` }
    : { inicio: `${ano}-07-01`, fim: `${ano}-12-31` };
}

function obterRelatorioMock(filtros: FiltrosRelatorio): RelatorioInstitucionalDTO {
  const TOTAL_COLHEITA_KG = 114.1;
  const TOTAL_RETIRADAS = 188;
  const TOTAL_MUDAS = 126;

  const catalogoCanteiros: Array<
    ConsolidadoCanteiroLinha & { grupoId: string; plantasSaudaveis: number }
  > = [
    {
      canteiroId: 1,
      canteiro: "Canteiro A",
      grupoId: "1",
      grupoResponsavel: "Grupo Folhosas",
      areaM2: 3.0,
      plantas: 156,
      plantasSaudaveis: 144,
      colheitaKg: null,
      sanidadePercentual: 92.3,
    },
    {
      canteiroId: 2,
      canteiro: "Canteiro B",
      grupoId: "2",
      grupoResponsavel: "Grupo Tomates",
      areaM2: 2.5,
      plantas: 130,
      plantasSaudaveis: 117,
      colheitaKg: null,
      sanidadePercentual: 90.0,
    },
    {
      canteiroId: 3,
      canteiro: "Canteiro C",
      grupoId: "sem-grupo",
      grupoResponsavel: "Sem grupo",
      areaM2: 2.0,
      plantas: 78,
      plantasSaudaveis: 62,
      colheitaKg: null,
      sanidadePercentual: 79.5,
    },
    {
      canteiroId: null,
      canteiro: "Sem canteiro / Entorno",
      grupoId: "entorno",
      grupoResponsavel: "—",
      areaM2: null,
      plantas: 156,
      plantasSaudaveis: 137,
      colheitaKg: null,
      sanidadePercentual: 87.8,
    },
  ];

  const linhasCanteiroFiltradas = catalogoCanteiros.filter((linha) => {
    const passaCanteiro =
      filtros.canteiroId === "todos"
        ? true
        : filtros.canteiroId === "entorno"
          ? linha.canteiroId === null
          : String(linha.canteiroId) === filtros.canteiroId;

    const passaGrupo =
      filtros.grupoId === "todos" ? true : linha.grupoId === filtros.grupoId;

    return passaCanteiro && passaGrupo;
  });

  const totalPlantasBase = catalogoCanteiros.reduce((acc, l) => acc + l.plantas, 0);
  const totalPlantasFiltradas = linhasCanteiroFiltradas.reduce((acc, l) => acc + l.plantas, 0);
  const plantasSaudaveisFiltradas = linhasCanteiroFiltradas.reduce(
    (acc, l) => acc + l.plantasSaudaveis,
    0
  );
  const proporcaoPlantas =
    totalPlantasBase > 0 ? totalPlantasFiltradas / totalPlantasBase : 0;
  const sanidadeFiltrada =
    totalPlantasFiltradas > 0
      ? Number(((plantasSaudaveisFiltradas / totalPlantasFiltradas) * 100).toFixed(1))
      : 0;

  const serieSemestralCompleta = [
    { semestre: "2022.2", colheitaKg: 12.4, registrosRetirada: 21 },
    { semestre: "2023.1", colheitaKg: 16.8, registrosRetirada: 28 },
    { semestre: "2023.2", colheitaKg: 18.2, registrosRetirada: 31 },
    { semestre: "2024.1", colheitaKg: 20.1, registrosRetirada: 34 },
    { semestre: "2024.2", colheitaKg: 22.6, registrosRetirada: 36 },
    { semestre: "2025.1", colheitaKg: 25.0, registrosRetirada: 38 },
  ];

  const serieSemestralFiltrada =
    filtros.periodo === "historico"
      ? serieSemestralCompleta
      : serieSemestralCompleta.filter((item) => item.semestre === filtros.periodo);

  const totalColheitaPeriodo = serieSemestralFiltrada.reduce((acc, i) => acc + i.colheitaKg, 0);
  const totalRetiradasPeriodo = serieSemestralFiltrada.reduce(
    (acc, i) => acc + i.registrosRetirada,
    0
  );
  const fatorEscala =
    (filtros.periodo === "historico" ? 1 : totalColheitaPeriodo / TOTAL_COLHEITA_KG) *
    proporcaoPlantas;

  const colheitaExibida =
    filtros.periodo === "historico" && proporcaoPlantas === 1
      ? TOTAL_COLHEITA_KG
      : Number((TOTAL_COLHEITA_KG * fatorEscala).toFixed(1));
  const retiradasExibidas = Math.round(TOTAL_RETIRADAS * fatorEscala);
  const mudasExibidas = Math.round(TOTAL_MUDAS * fatorEscala);

  const variacaoSemestralColheita = 10.6;
  const pancMedicinaisFiltradas = Math.round(74 * proporcaoPlantas);
  const nativasFiltradas = Math.round(43 * proporcaoPlantas);

  const emCanteirosFiltradas = linhasCanteiroFiltradas
    .filter((l) => l.canteiroId !== null)
    .reduce((acc, l) => acc + l.plantas, 0);
  const entornoFiltradas = linhasCanteiroFiltradas
    .filter((l) => l.canteiroId === null)
    .reduce((acc, l) => acc + l.plantas, 0);

  const porEspecieBase: ConsolidadoEspecieLinha[] = [
    {
      especieId: 1,
      especie: "Alface",
      tipo: "Convencional",
      origem: "Exótica",
      quantidadePlantas: Math.round(130 * proporcaoPlantas),
      sanidadePercentual: totalPlantasFiltradas > 0 ? 92.3 : 0,
      mudasDistribuidas: Math.round(32 * fatorEscala),
    },
    {
      especieId: 2,
      especie: "Tomate",
      tipo: "Convencional",
      origem: "Exótica",
      quantidadePlantas: Math.round(104 * proporcaoPlantas),
      sanidadePercentual: totalPlantasFiltradas > 0 ? 88.5 : 0,
      mudasDistribuidas: Math.round(26 * fatorEscala),
    },
  ];

  const porGrupoBase: ConsolidadoGrupoLinha[] = [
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
  ].filter((g) => {
    const passaGrupo = filtros.grupoId === "todos" || String(g.grupoId) === filtros.grupoId;
    const passaCanteiro =
      filtros.canteiroId === "todos" ||
      (filtros.canteiroId === "1" && g.grupoId === 1) ||
      (filtros.canteiroId === "2" && g.grupoId === 2);
    return passaGrupo && passaCanteiro;
  });

  const escalaParte = (peso: number) => Number((peso * fatorEscala).toFixed(1));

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
        valorPrincipal: `${colheitaExibida.toFixed(1).replace(".", ",")} kg`,
        subtitulo: `${retiradasExibidas} retiradas`,
        variacaoPercentual: variacaoSemestralColheita,
        tomDestaque: "positivo",
        detalheDestaque:
          filtros.periodo === "historico"
            ? `+${variacaoSemestralColheita.toFixed(1).replace(".", ",")}% vs semestre ant. (fictício)`
            : `Recorte ${filtros.periodo} (fictício)`,
        rodapeFonte: "Histórico • método não informado",
      },
      biodiversidadeAtiva: {
        valorPrincipal:
          totalPlantasFiltradas === 0
            ? "0/143"
            : `${Math.max(1, Math.round(88 * proporcaoPlantas))}/143`,
        subtitulo: "espécies presentes / inventariadas",
        tomDestaque: "positivo",
        detalheDestaque: `${pancMedicinaisFiltradas} PANC/medicinais • ${nativasFiltradas} nativas`,
        rodapeFonte: "Inventário de campo • histórico",
      },
      mudasDistribuidas: {
        valorPrincipal: String(mudasExibidas),
        subtitulo: `unidades • ${totalPlantasFiltradas === 0 ? 0 : Math.max(1, Math.round(29 * proporcaoPlantas))} espécies`,
        tomDestaque: "positivo",
        detalheDestaque: "Cultivadas e distribuídas",
        rodapeFonte: "Histórico • Mudas_por_especie",
      },
      sanidadeVegetal: {
        valorPrincipal: `${sanidadeFiltrada.toFixed(1).replace(".", ",")}%`,
        subtitulo: `${plantasSaudaveisFiltradas}/${totalPlantasFiltradas} plantas sem praga ativa`,
        tomDestaque: "neutro",
        detalheDestaque: "Exemplo fictício • dados demonstrativos",
        rodapeFonte: "PLANTA + PLANTA_PRAGA",
      },
    },
    producaoSemestral: {
      itens: serieSemestralFiltrada.map((item) => ({
        ...item,
        colheitaKg: Number((item.colheitaKg * proporcaoPlantas).toFixed(1)),
        registrosRetirada: Math.round(item.registrosRetirada * proporcaoPlantas),
      })),
      totalKg: Number((totalColheitaPeriodo * proporcaoPlantas).toFixed(1)),
      totalRegistros: Math.round(totalRetiradasPeriodo * proporcaoPlantas),
    },
    cultivoAtivo: {
      totalPlantas: totalPlantasFiltradas,
      emCanteiros: emCanteirosFiltradas,
      entorno: entornoFiltradas,
      distribuicao: [
        {
          especie: "Alface",
          quantidade: Math.round(130 * proporcaoPlantas),
          percentual: totalPlantasFiltradas > 0 ? 25 : 0,
        },
        {
          especie: "Tomate",
          quantidade: Math.round(104 * proporcaoPlantas),
          percentual: totalPlantasFiltradas > 0 ? 20 : 0,
        },
        {
          especie: "Manjericão",
          quantidade: Math.round(52 * proporcaoPlantas),
          percentual: totalPlantasFiltradas > 0 ? 10 : 0,
        },
        {
          especie: "Outras",
          quantidade: Math.round(234 * proporcaoPlantas),
          percentual: totalPlantasFiltradas > 0 ? 45 : 0,
        },
      ],
    },
    porPartePlanta: [
      { categoria: "Folha", pesoKg: escalaParte(42.5) },
      { categoria: "Fruto", pesoKg: escalaParte(31.8) },
      { categoria: "Flor", pesoKg: escalaParte(8.6) },
      { categoria: "Raiz", pesoKg: escalaParte(7.4) },
      { categoria: "Talos", pesoKg: escalaParte(6.2) },
      { categoria: "Rizoma", pesoKg: escalaParte(5.1) },
      { categoria: "Galho", pesoKg: escalaParte(4.6) },
      { categoria: "Semente", pesoKg: escalaParte(3.9) },
      { categoria: "Muda", pesoKg: escalaParte(4.0) },
    ],
    porDestino: [
      { categoria: "Consumo próprio", pesoKg: escalaParte(38.5) },
      { categoria: "Mudinha", pesoKg: escalaParte(21.2) },
      { categoria: "Horta doméstica", pesoKg: escalaParte(15.4) },
      { categoria: "Horta institucional", pesoKg: escalaParte(11.6) },
      { categoria: "Laboratório DNUT", pesoKg: escalaParte(9.8) },
      { categoria: "Pesquisa", pesoKg: escalaParte(7.2) },
      { categoria: "Teste de receita", pesoKg: escalaParte(6.1) },
      { categoria: "Demonstração", pesoKg: escalaParte(4.3) },
    ],
    topEspeciesRetiradas: {
      itens: [
        {
          especie: "Alface",
          retiradas: Math.round(48 * fatorEscala),
          mudas: Math.round(32 * fatorEscala),
        },
        {
          especie: "Tomate",
          retiradas: Math.round(39 * fatorEscala),
          mudas: Math.round(26 * fatorEscala),
        },
        {
          especie: "Manjericão",
          retiradas: Math.round(27 * fatorEscala),
          mudas: Math.round(20 * fatorEscala),
        },
        {
          especie: "Ora-pro-nóbis",
          retiradas: Math.round(22 * fatorEscala),
          mudas: Math.round(18 * fatorEscala),
        },
        {
          especie: "Couve",
          retiradas: Math.round(18 * fatorEscala),
          mudas: Math.round(14 * fatorEscala),
        },
      ],
      outrasRetiradas: Math.round(34 * fatorEscala),
      outrasMudas: Math.round(16 * fatorEscala),
      totalRetiradas: retiradasExibidas,
      totalMudas: mudasExibidas,
      totalEspecies:
        totalPlantasFiltradas === 0 ? 0 : Math.max(1, Math.round(29 * proporcaoPlantas)),
    },
    manejoFitossanitario: {
      pragas: [
        {
          praga: "Pulgões",
          ativas: Math.round(30 * proporcaoPlantas),
          resolvidas: Math.round(72 * proporcaoPlantas),
        },
        {
          praga: "Lagartas",
          ativas: Math.round(18 * proporcaoPlantas),
          resolvidas: Math.round(42 * proporcaoPlantas),
        },
        {
          praga: "Cochonilhas",
          ativas: Math.round(12 * proporcaoPlantas),
          resolvidas: Math.round(26 * proporcaoPlantas),
        },
      ],
      totalAtivas: Math.round(60 * proporcaoPlantas),
      totalResolvidas: Math.round(140 * proporcaoPlantas),
      totalTratadas: Math.round(160 * proporcaoPlantas),
      totalMonitoradas: Math.round(40 * proporcaoPlantas),
      eficaciaPastas: [
        {
          pasta: "Alho e pimenta",
          resolvidas: Math.round(72 * proporcaoPlantas),
          tratadas: Math.round(80 * proporcaoPlantas),
          percentualEficacia: 90.0,
        },
        {
          pasta: "Neem",
          resolvidas: Math.round(43 * proporcaoPlantas),
          tratadas: Math.round(50 * proporcaoPlantas),
          percentualEficacia: 86.0,
        },
        {
          pasta: "Sabão neutro",
          resolvidas: Math.round(25 * proporcaoPlantas),
          tratadas: Math.round(30 * proporcaoPlantas),
          percentualEficacia: 83.3,
        },
      ],
    },
    engajamentoZeladoria: {
      grupos: porGrupoBase.map((g) => ({
        grupoId: g.grupoId,
        grupo: g.grupo,
        integrantes: g.integrantes,
        canteiros: 1,
      })),
      canteirosSemResponsavel: linhasCanteiroFiltradas
        .filter((l) => l.canteiroId !== null && l.grupoResponsavel === "Sem grupo")
        .map((l) => l.canteiro),
      totalIntegrantes: porGrupoBase.reduce((acc, g) => acc + g.integrantes, 0),
    },
    consolidado: {
      porCanteiro: linhasCanteiroFiltradas.map((linha) => ({
        canteiroId: linha.canteiroId,
        canteiro: linha.canteiro,
        grupoResponsavel: linha.grupoResponsavel,
        areaM2: linha.areaM2,
        plantas: linha.plantas,
        colheitaKg: linha.colheitaKg,
        sanidadePercentual: linha.sanidadePercentual,
      })),
      porEspecie: porEspecieBase,
      porGrupo: porGrupoBase,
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
    supabase.from("planta_praga").select("id, planta_id, praga_id, data_observacao, data_resolucao"),
    supabase.from("pasta").select("id, nome"),
    supabase
      .from("aplicacao_planta")
      .select("aplicacao_id, planta_id, planta_praga_id, aplicacao_pasta(pasta_id, data_aplicacao)"),
  ]);

  const especies = especiesRes.data ?? [];
  const todosCanteiros = canteirosRes.data ?? [];
  const todosGrupos = gruposRes.data ?? [];
  const grupoPessoas = grupoPessoaRes.data ?? [];
  const todasPlantasAtivas = (plantasRes.data ?? []).filter((p) => p.status === "ativa");
  const pragas = pragasRes.data ?? [];
  const todosPlantaPragas = plantaPragaRes.data ?? [];
  const pastas = pastasRes.data ?? [];
  const todasAplicacoesPlanta = aplicacaoPlantaRes.data ?? [];

  const grupoPorCanteiro = new Map<number, { id: number; nome: string }>();
  for (const grupo of todosGrupos) {
    if (grupo.canteiro_id !== null) {
      grupoPorCanteiro.set(grupo.canteiro_id, { id: grupo.id, nome: grupo.nome });
    }
  }

  const canteirosFiltrados = todosCanteiros.filter((c) => {
    if (filtros.canteiroId === "entorno") return false;
    if (filtros.canteiroId !== "todos" && String(c.id) !== filtros.canteiroId) return false;

    const grupo = grupoPorCanteiro.get(c.id);
    if (filtros.grupoId === "sem-grupo") return !grupo;
    if (filtros.grupoId !== "todos") return String(grupo?.id ?? "") === filtros.grupoId;
    return true;
  });

  const idsCanteirosPermitidos = new Set(canteirosFiltrados.map((c) => c.id));
  const incluirEntorno =
    (filtros.canteiroId === "todos" || filtros.canteiroId === "entorno") &&
    filtros.grupoId === "todos";

  const plantasFiltradas = todasPlantasAtivas.filter((p) => {
    if (p.canteiro_id === null) {
      return incluirEntorno;
    }
    return idsCanteirosPermitidos.has(p.canteiro_id);
  });

  const idsPlantasPermitidas = new Set(plantasFiltradas.map((p) => p.id));
  const intervalo = intervaloDoPeriodo(filtros.periodo);

  const plantaPragas = todosPlantaPragas.filter((pp) => {
    if (!idsPlantasPermitidas.has(pp.planta_id)) return false;
    if (!intervalo) return true;
    return pp.data_observacao >= intervalo.inicio && pp.data_observacao <= intervalo.fim;
  });

  const aplicacoesPlanta = todasAplicacoesPlanta.filter((reg) => {
    if (!idsPlantasPermitidas.has(reg.planta_id)) return false;
    if (!intervalo) return true;
    const pastaObj = Array.isArray(reg.aplicacao_pasta)
      ? reg.aplicacao_pasta[0]
      : reg.aplicacao_pasta;
    const dataAp = pastaObj?.data_aplicacao;
    return Boolean(dataAp && dataAp >= intervalo.inicio && dataAp <= intervalo.fim);
  });

  const plantasComPragaAtiva = new Set(
    plantaPragas.filter((pp) => pp.data_resolucao === null).map((pp) => pp.planta_id)
  );

  const totalPlantas = plantasFiltradas.length;
  const plantasSaudaveis = plantasFiltradas.filter((p) => !plantasComPragaAtiva.has(p.id)).length;
  const sanidadeGeral =
    totalPlantas > 0 ? Number(((plantasSaudaveis / totalPlantas) * 100).toFixed(1)) : 0;

  const especiesPresentes = new Set(plantasFiltradas.map((p) => p.especie_id)).size;
  const emCanteiros = plantasFiltradas.filter((p) => p.canteiro_id !== null).length;
  const entorno = plantasFiltradas.filter((p) => p.canteiro_id === null).length;

  const contagemPorEspecie = new Map<number, number>();
  for (const planta of plantasFiltradas) {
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

  const porCanteiro: ConsolidadoCanteiroLinha[] = canteirosFiltrados.map((c) => {
    const plantasCanteiro = plantasFiltradas.filter((p) => p.canteiro_id === c.id);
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
        plantasCanteiro.length > 0
          ? Number(((saudaveis / plantasCanteiro.length) * 100).toFixed(1))
          : 0,
    };
  });

  if (incluirEntorno) {
    const plantasEntorno = plantasFiltradas.filter((p) => p.canteiro_id === null);
    const saudaveisEntorno = plantasEntorno.filter((p) => !plantasComPragaAtiva.has(p.id)).length;
    porCanteiro.push({
      canteiroId: null,
      canteiro: "Sem canteiro / Entorno",
      grupoResponsavel: "—",
      areaM2: null,
      plantas: plantasEntorno.length,
      colheitaKg: null,
      sanidadePercentual:
        plantasEntorno.length > 0
          ? Number(((saudaveisEntorno / plantasEntorno.length) * 100).toFixed(1))
          : 0,
    });
  }

  const porEspecie: ConsolidadoEspecieLinha[] = especies
    .map((e) => {
      const plantasEspecie = plantasFiltradas.filter((p) => p.especie_id === e.id);
      const saudaveis = plantasEspecie.filter((p) => !plantasComPragaAtiva.has(p.id)).length;
      return {
        especieId: e.id,
        especie: e.nome_popular,
        tipo: "—",
        origem: "—",
        quantidadePlantas: plantasEspecie.length,
        sanidadePercentual:
          plantasEspecie.length > 0
            ? Number(((saudaveis / plantasEspecie.length) * 100).toFixed(1))
            : 0,
        mudasDistribuidas: null,
      };
    })
    .filter((item) => item.quantidadePlantas > 0);

  const gruposFiltrados = todosGrupos.filter((g) => {
    if (filtros.grupoId === "sem-grupo") return false;
    if (filtros.grupoId !== "todos" && String(g.id) !== filtros.grupoId) return false;
    if (filtros.canteiroId === "entorno") return false;
    if (filtros.canteiroId !== "todos" && String(g.canteiro_id ?? "") !== filtros.canteiroId) {
      return false;
    }
    return true;
  });

  const idsGruposPermitidos = new Set(gruposFiltrados.map((g) => g.id));
  const integrantesPorGrupo = new Map<number, number>();
  const pessoasUnicas = new Set<number>();

  for (const gp of grupoPessoas) {
    if (!idsGruposPermitidos.has(gp.grupo_id)) continue;
    integrantesPorGrupo.set(gp.grupo_id, (integrantesPorGrupo.get(gp.grupo_id) ?? 0) + 1);
    pessoasUnicas.add(gp.pessoa_id);
  }

  const porGrupo: ConsolidadoGrupoLinha[] = gruposFiltrados.map((g) => {
    const canteiro = todosCanteiros.find((c) => c.id === g.canteiro_id);
    const plantasGrupo = g.canteiro_id
      ? plantasFiltradas.filter((p) => p.canteiro_id === g.canteiro_id)
      : [];
    const saudaveis = plantasGrupo.filter((p) => !plantasComPragaAtiva.has(p.id)).length;

    return {
      grupoId: g.id,
      grupo: g.nome,
      canteiro: canteiro ? canteiro.nome : "(sem canteiro)",
      integrantes: integrantesPorGrupo.get(g.id) ?? 0,
      plantasSobCuidado: plantasGrupo.length,
      sanidadePercentual:
        plantasGrupo.length > 0 ? Number(((saudaveis / plantasGrupo.length) * 100).toFixed(1)) : 0,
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
    const pastaObj = Array.isArray(reg.aplicacao_pasta)
      ? reg.aplicacao_pasta[0]
      : reg.aplicacao_pasta;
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
        percentualEficacia:
          st.tratadas > 0 ? Number(((st.resolvidas / st.tratadas) * 100).toFixed(1)) : 0,
      };
    })
    .filter((item) => item.tratadas > 0)
    .sort((a, b) => b.percentualEficacia - a.percentualEficacia);

  const canteirosSemResponsavel = canteirosFiltrados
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
        ...todosCanteiros.map((c) => ({ valor: String(c.id), rotulo: c.nome })),
        { valor: "entorno", rotulo: "Fora de canteiros (entorno)" },
      ],
      grupos: [
        { valor: "todos", rotulo: "Todos" },
        ...todosGrupos.map((g) => ({ valor: String(g.id), rotulo: g.nome })),
        { valor: "sem-grupo", rotulo: "Sem grupo" },
      ],
    },
    kpis: {
      colheitaTotal: incluirFallbackHistorico
        ? baseMock.kpis.colheitaTotal
        : {
            valorPrincipal: "—",
            subtitulo: "Sem registros no banco V1",
            variacaoPercentual: null,
            tomDestaque: "neutro",
            detalheDestaque: "Aguardando módulo de colheita",
            rodapeFonte: "Schema V1",
          },
      biodiversidadeAtiva: {
        valorPrincipal: `${especiesPresentes}/${especies.length}`,
        subtitulo: "espécies presentes / catalogadas",
        tomDestaque: "positivo",
        detalheDestaque: `${emCanteiros} em canteiros • ${entorno} no entorno`,
        rodapeFonte: "ESPECIE + PLANTA",
      },
      mudasDistribuidas: incluirFallbackHistorico
        ? baseMock.kpis.mudasDistribuidas
        : {
            valorPrincipal: "—",
            subtitulo: "Sem registros no banco V1",
            variacaoPercentual: null,
            tomDestaque: "neutro",
            detalheDestaque: "Aguardando módulo de mudas",
            rodapeFonte: "Schema V1",
          },
      sanidadeVegetal: {
        valorPrincipal: `${String(sanidadeGeral).replace(".", ",")}%`,
        subtitulo: `${plantasSaudaveis}/${totalPlantas} plantas sem praga ativa`,
        tomDestaque: "positivo",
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
      grupos: gruposFiltrados.map((g) => ({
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