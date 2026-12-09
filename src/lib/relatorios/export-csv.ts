import type {
  ConsolidadoCanteiroLinha,
  ConsolidadoEspecieLinha,
  ConsolidadoGrupoLinha,
  KpisRelatorio,
  RelatorioInstitucionalDTO,
} from "@/types/relatorios";

type ValorCSV = string | number | null | undefined;

export type TabelaAtivaConsolidadoCSV =
  | {
      tipo: "canteiro";
      linhas: readonly ConsolidadoCanteiroLinha[];
    }
  | {
      tipo: "especie";
      linhas: readonly ConsolidadoEspecieLinha[];
    }
  | {
      tipo: "grupo";
      linhas: readonly ConsolidadoGrupoLinha[];
    };

export type EscopoBuscaExportacaoCSV = "aba-ativa" | "tabelas" | "nenhuma";

export type RecorteExportacaoCSV =
  | "aba-por-canteiro"
  | "aba-por-especie"
  | "aba-por-grupo"
  | "indicadores-resumidos"
  | "consolidado-geral";

export type ContextoMetadadosRelatorioCSV = Pick<
  RelatorioInstitucionalDTO,
  "metadados" | "filtrosAtivos" | "opcoesFiltro"
>;

export interface OpcoesMetadadosCSV {
  recorte: string;
  busca: string;
  escopoBusca: EscopoBuscaExportacaoCSV;
}

function formatarValorCSV(valor: ValorCSV): string {
  if (valor === null || valor === undefined) return "-";
  if (typeof valor === "number") {
    return new Intl.NumberFormat("pt-BR", {
      useGrouping: false,
      maximumFractionDigits: 20,
    }).format(valor);
  }
  return valor;
}

function escaparCampoCSV(valor: ValorCSV): string {
  const texto = formatarValorCSV(valor);
  if (/[;"\r\n]/.test(texto)) {
    return `"${texto.replace(/"/g, '""')}"`;
  }
  return texto;
}

function serializarLinhasCSV(linhas: readonly (readonly ValorCSV[])[]): string {
  return (
    "\uFEFF" +
    linhas
      .map((linha) => linha.map(escaparCampoCSV).join(";"))
      .join("\r\n")
  );
}

function obterDataEmissao(geradoEm: string): Date {
  const data = new Date(geradoEm);
  if (Number.isNaN(data.getTime())) {
    throw new Error(`Data de emissão inválida: ${geradoEm}`);
  }
  return data;
}

function obterParteData(data: Date, parteDesejada: string): string {
  const parte = new Intl.DateTimeFormat("pt-BR", {
    timeZone: "America/Sao_Paulo",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  })
    .formatToParts(data)
    .find(({ type }) => type === parteDesejada);

  if (!parte) {
    throw new Error(`Não foi possível formatar a parte de data: ${parteDesejada}`);
  }
  return parte.value;
}

function rotularFiltro(
  opcoes: readonly { valor: string; rotulo: string }[],
  valor: string
): string {
  return opcoes.find((opcao) => opcao.valor === valor)?.rotulo ?? valor;
}

function descreverBusca(
  busca: string,
  escopo: EscopoBuscaExportacaoCSV
): string {
  const termo = busca.trim();
  if (!termo) return "Sem busca textual";
  if (escopo === "nenhuma") {
    return `Não aplicada aos KPIs (termo informado: ${termo})`;
  }
  if (escopo === "aba-ativa") {
    return `Aplicada à aba ativa: ${termo}`;
  }
  return `Aplicada às tabelas; não aplicada aos KPIs: ${termo}`;
}

function rotularFonteCSV(
  fonte: RelatorioInstitucionalDTO["metadados"]["fonteAtual"]
): string {
  switch (fonte) {
    case "mock":
      return "Demonstrativo (dados fictícios)";
    case "supabase":
      return "Dados reais (Supabase)";
    case "hibrido":
      return "Híbrido (Supabase e séries demonstrativas)";
  }
}

export function formatarDataHoraEmissaoCSV(geradoEm: string): string {
  return new Intl.DateTimeFormat("pt-BR", {
    day: "2-digit",
    month: "2-digit",
    year: "numeric",
    hour: "2-digit",
    minute: "2-digit",
    second: "2-digit",
    timeZone: "America/Sao_Paulo",
  }).format(obterDataEmissao(geradoEm));
}

export function formatarDataArquivoCSV(geradoEm: string): string {
  const data = obterDataEmissao(geradoEm);
  const ano = obterParteData(data, "year");
  const mes = obterParteData(data, "month");
  const dia = obterParteData(data, "day");
  return `${ano}-${mes}-${dia}`;
}

export function nomearArquivoRelatorioCSV(
  recorte: RecorteExportacaoCSV,
  geradoEm: string
): string {
  return `relatorio-pls-ufrn_${recorte}_${formatarDataArquivoCSV(geradoEm)}.csv`;
}

export function serializarMetadadosRelatorioCSV(
  relatorio: ContextoMetadadosRelatorioCSV,
  opcoes: OpcoesMetadadosCSV
): string {
  const { filtrosAtivos, metadados, opcoesFiltro } = relatorio;
  const dataEmissao = formatarDataHoraEmissaoCSV(metadados.geradoEm);

  return serializarLinhasCSV([
    ["Instituição / Programa", "PLS/UFRN"],
    ["Relatório", metadados.titulo],
    ["Selo", metadados.selo],
    ["Recorte", opcoes.recorte],
    ["Data/hora de emissão (Brasília)", dataEmissao],
    [
      "Período aplicado",
      rotularFiltro(opcoesFiltro.periodos, filtrosAtivos.periodo),
    ],
    [
      "Canteiro / Entorno aplicado",
      rotularFiltro(opcoesFiltro.canteiros, filtrosAtivos.canteiroId),
    ],
    [
      "Grupo aplicado",
      rotularFiltro(opcoesFiltro.grupos, filtrosAtivos.grupoId),
    ],
    ["Busca textual", descreverBusca(opcoes.busca, opcoes.escopoBusca)],
    ["Natureza dos dados", rotularFonteCSV(metadados.fonteAtual)],
    ["Aviso", metadados.avisoDemonstrativo],
  ]);
}

export function adicionarMetadadosRelatorioCSV(
  csv: string,
  relatorio: ContextoMetadadosRelatorioCSV,
  opcoes: OpcoesMetadadosCSV
): string {
  if (!csv.startsWith("\uFEFF")) {
    throw new Error("O conteúdo CSV deve começar com BOM UTF-8.");
  }
  const metadadosCSV = serializarMetadadosRelatorioCSV(relatorio, opcoes);
  return `${metadadosCSV}\r\n\r\n${csv.slice(1)}`;
}

export function serializarTabelaAtivaConsolidadoCSV(
  tabela: TabelaAtivaConsolidadoCSV
): string {
  switch (tabela.tipo) {
    case "canteiro":
      return serializarLinhasCSV([
        [
          "Canteiro",
          "Grupo Responsável",
          "Área (m²)",
          "Plantas",
          "Colheita (kg)",
          "Sanidade (%)",
        ],
        ...tabela.linhas.map((linha) => [
          linha.canteiro,
          linha.grupoResponsavel,
          linha.areaM2,
          linha.plantas,
          linha.colheitaKg,
          linha.sanidadePercentual,
        ]),
      ]);
    case "especie":
      return serializarLinhasCSV([
        [
          "Espécie",
          "Tipo",
          "Origem",
          "Qtd. Plantas",
          "Sanidade (%)",
          "Mudas Distribuídas",
        ],
        ...tabela.linhas.map((linha) => [
          linha.especie,
          linha.tipo,
          linha.origem,
          linha.quantidadePlantas,
          linha.sanidadePercentual,
          linha.mudasDistribuidas,
        ]),
      ]);
    case "grupo":
      return serializarLinhasCSV([
        [
          "Grupo",
          "Canteiro",
          "Integrantes",
          "Plantas sob Cuidado",
          "Sanidade (%)",
        ],
        ...tabela.linhas.map((linha) => [
          linha.grupo,
          linha.canteiro,
          linha.integrantes,
          linha.plantasSobCuidado,
          linha.sanidadePercentual,
        ]),
      ]);
  }
}

export function serializarResumoKpisCSV(kpis: KpisRelatorio): string {
  const indicadores = [
    ["Colheita Total", kpis.colheitaTotal],
    ["Biodiversidade Ativa", kpis.biodiversidadeAtiva],
    ["Mudas Distribuídas", kpis.mudasDistribuidas],
    ["Sanidade Vegetal", kpis.sanidadeVegetal],
  ] as const;

  return serializarLinhasCSV([
    [
      "Indicador",
      "Valor Principal",
      "Subtítulo",
      "Destaque",
      "Tom do Destaque",
      "Variação (%)",
      "Fonte/Rodapé",
    ],
    ...indicadores.map(([indicador, kpi]) => [
      indicador,
      kpi.valorPrincipal,
      kpi.subtitulo,
      kpi.detalheDestaque,
      kpi.tomDestaque,
      kpi.variacaoPercentual,
      kpi.rodapeFonte,
    ]),
  ]);
}

export function kpisCSVTemRegistros(kpis: KpisRelatorio): boolean {
  return Object.values(kpis).some(({ valorPrincipal }) => {
    const valor = valorPrincipal.trim();
    return valor !== "" && valor !== "—";
  });
}

export function serializarConsolidadoCompletoCSV(
  consolidado: RelatorioInstitucionalDTO["consolidado"]
): string {
  return serializarLinhasCSV([
    ["Consolidado por Canteiro"],
    [
      "Canteiro",
      "Grupo Responsável",
      "Área (m²)",
      "Plantas",
      "Colheita (kg)",
      "Sanidade (%)",
    ],
    ...consolidado.porCanteiro.map((linha) => [
      linha.canteiro,
      linha.grupoResponsavel,
      linha.areaM2,
      linha.plantas,
      linha.colheitaKg,
      linha.sanidadePercentual,
    ]),
    [],
    ["Consolidado por Espécie"],
    [
      "Espécie",
      "Tipo",
      "Origem",
      "Qtd. Plantas",
      "Sanidade (%)",
      "Mudas Distribuídas",
    ],
    ...consolidado.porEspecie.map((linha) => [
      linha.especie,
      linha.tipo,
      linha.origem,
      linha.quantidadePlantas,
      linha.sanidadePercentual,
      linha.mudasDistribuidas,
    ]),
    [],
    ["Consolidado por Grupo"],
    [
      "Grupo",
      "Canteiro",
      "Integrantes",
      "Plantas sob Cuidado",
      "Sanidade (%)",
    ],
    ...consolidado.porGrupo.map((linha) => [
      linha.grupo,
      linha.canteiro,
      linha.integrantes,
      linha.plantasSobCuidado,
      linha.sanidadePercentual,
    ]),
  ]);
}

export function relatorioCompletoCSVTemRegistros(
  kpis: KpisRelatorio,
  consolidado: RelatorioInstitucionalDTO["consolidado"]
): boolean {
  return (
    kpisCSVTemRegistros(kpis) ||
    consolidado.porCanteiro.length > 0 ||
    consolidado.porEspecie.length > 0 ||
    consolidado.porGrupo.length > 0
  );
}

export function serializarRelatorioCompletoCSV(
  kpis: KpisRelatorio,
  consolidado: RelatorioInstitucionalDTO["consolidado"]
): string {
  const csvKpis = serializarResumoKpisCSV(kpis);
  const csvConsolidado = serializarConsolidadoCompletoCSV(consolidado);
  return `${csvKpis}\r\n\r\n${csvConsolidado.slice(1)}`;
}
