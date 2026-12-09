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
