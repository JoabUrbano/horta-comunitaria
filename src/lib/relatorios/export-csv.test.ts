import { describe, expect, it } from "vitest";
import {
  adicionarMetadadosRelatorioCSV,
  formatarDataArquivoCSV,
  formatarDataHoraEmissaoCSV,
  nomearArquivoRelatorioCSV,
  serializarConsolidadoCompletoCSV,
  serializarRelatorioCompletoCSV,
  serializarMetadadosRelatorioCSV,
  serializarResumoKpisCSV,
  serializarTabelaAtivaConsolidadoCSV,
  kpisCSVTemRegistros,
  relatorioCompletoCSVTemRegistros,
  type ContextoMetadadosRelatorioCSV,
  type RecorteExportacaoCSV,
} from "./export-csv";
import type { KpisRelatorio } from "@/types/relatorios";

describe("serializarTabelaAtivaConsolidadoCSV", () => {
  it("serializa os dados visíveis em formato Excel PT-BR e escapa caracteres especiais", () => {
    const csv = serializarTabelaAtivaConsolidadoCSV({
      tipo: "canteiro",
      linhas: [
        Object.assign(
          {
            canteiroId: 1,
            canteiro: 'Pátio;"norte"\nA',
            grupoResponsavel: 'Grupo; "Verde"',
            areaM2: 1.25,
            plantas: 3,
            colheitaKg: null,
            sanidadePercentual: 80.5,
          },
          { pessoa: "Nome Pessoal" }
        ),
      ],
    });

    expect(csv).toBe(
      '\uFEFFCanteiro;Grupo Responsável;Área (m²);Plantas;Colheita (kg);Sanidade (%)\r\n"Pátio;""norte""\nA";"Grupo; ""Verde""";1,25;3;-;80,5'
    );
    expect(csv).not.toContain("Nome Pessoal");
  });

  it("serializa as colunas da aba de espécies sem incluir identificadores", () => {
    const csv = serializarTabelaAtivaConsolidadoCSV({
      tipo: "especie",
      linhas: [
        {
          especieId: 5,
          especie: "Alface",
          tipo: "Folhosa",
          origem: "Muda",
          quantidadePlantas: 12,
          sanidadePercentual: 95,
          mudasDistribuidas: null,
        },
      ],
    });

    expect(csv).toContain("Espécie;Tipo;Origem;Qtd. Plantas;Sanidade (%);Mudas Distribuídas");
    expect(csv).toContain("Alface;Folhosa;Muda;12;95;-");
    expect(csv).not.toContain("especieId");
  });

  it("serializa as colunas da aba de grupos", () => {
    const csv = serializarTabelaAtivaConsolidadoCSV({
      tipo: "grupo",
      linhas: [
        {
          grupoId: 3,
          grupo: "Grupo Verde",
          canteiro: "Canteiro A",
          integrantes: 5,
          plantasSobCuidado: 8,
          sanidadePercentual: 90,
        },
      ],
    });

    expect(csv).toContain("Grupo;Canteiro;Integrantes;Plantas sob Cuidado;Sanidade (%)");
    expect(csv).toContain("Grupo Verde;Canteiro A;5;8;90");
    expect(csv).not.toContain("grupoId");
  });
});

describe("serializarResumoKpisCSV", () => {
  it("exporta os quatro indicadores e representa campos opcionais ausentes como hífen", () => {
    const kpi = {
      valorPrincipal: "10",
      subtitulo: "unidades",
      detalheDestaque: "Estável",
      rodapeFonte: "Registros",
    };
    const kpis: KpisRelatorio = {
      colheitaTotal: kpi,
      biodiversidadeAtiva: kpi,
      mudasDistribuidas: kpi,
      sanidadeVegetal: kpi,
    };

    const csv = serializarResumoKpisCSV(kpis);

    expect(csv.startsWith("\uFEFF")).toBe(true);
    expect(csv).toContain("Colheita Total;10;unidades;Estável;-;-;Registros");
    expect(csv).toContain("Biodiversidade Ativa;10;unidades;Estável;-;-;Registros");
    expect(csv).toContain("Mudas Distribuídas;10;unidades;Estável;-;-;Registros");
    expect(csv).toContain("Sanidade Vegetal;10;unidades;Estável;-;-;Registros");
  });

  it("não serializa propriedades pessoais extras dos KPIs", () => {
    const kpi = Object.assign(
      {
        valorPrincipal: "10",
        subtitulo: "unidades",
        detalheDestaque: "Estável",
        rodapeFonte: "Registros",
      },
      { pessoa: "Nome que não deve ser exportado" }
    );
    const csv = serializarResumoKpisCSV({
      colheitaTotal: kpi,
      biodiversidadeAtiva: kpi,
      mudasDistribuidas: kpi,
      sanidadeVegetal: kpi,
    });

    expect(csv).not.toContain("pessoa");
    expect(csv).not.toContain("Nome que não deve ser exportado");
  });

  it("considera indisponíveis os KPIs sem valor, mas trata zero como dado válido", () => {
    const semDados = {
      valorPrincipal: "—",
      subtitulo: "Sem registros",
      detalheDestaque: "—",
      rodapeFonte: "—",
    };
    const kpis: KpisRelatorio = {
      colheitaTotal: semDados,
      biodiversidadeAtiva: semDados,
      mudasDistribuidas: semDados,
      sanidadeVegetal: semDados,
    };

    expect(kpisCSVTemRegistros(kpis)).toBe(false);
    expect(
      relatorioCompletoCSVTemRegistros(kpis, {
        porCanteiro: [],
        porEspecie: [],
        porGrupo: [],
      })
    ).toBe(false);
    expect(
      kpisCSVTemRegistros({
        ...kpis,
        mudasDistribuidas: { ...semDados, valorPrincipal: "0" },
      })
    ).toBe(true);
  });
});

describe("serializarConsolidadoCompletoCSV", () => {
  it("inclui as três seções agregadas sem serializar propriedades pessoais extras", () => {
    const consolidado = {
      porCanteiro: [
        Object.assign(
          {
            canteiroId: 1,
            canteiro: "Canteiro A",
            grupoResponsavel: "Grupo Verde",
            areaM2: 2,
            plantas: 8,
            colheitaKg: null,
            sanidadePercentual: 90,
          },
          { pessoa: "Nome Pessoal" }
        ),
      ],
      porEspecie: [
        {
          especieId: 2,
          especie: "Tomate",
          tipo: "Fruto",
          origem: "Semente",
          quantidadePlantas: 4,
          sanidadePercentual: 75,
          mudasDistribuidas: 1,
        },
      ],
      porGrupo: [
        Object.assign(
          {
            grupoId: 3,
            grupo: "Grupo Verde",
            canteiro: "Canteiro A",
            integrantes: 5,
            plantasSobCuidado: 8,
            sanidadePercentual: 90,
          },
          { pessoa: "Outra Pessoa" }
        ),
      ],
    };

    const csv = serializarConsolidadoCompletoCSV(consolidado);

    expect(csv.startsWith("\uFEFF")).toBe(true);
    expect(csv).toContain("Consolidado por Canteiro");
    expect(csv).toContain("Consolidado por Espécie");
    expect(csv).toContain("Consolidado por Grupo");
    expect(csv).toContain("Canteiro A;Grupo Verde;2;8;-;90");
    expect(csv).toContain("Tomate;Fruto;Semente;4;75;1");
    expect(csv).toContain("Grupo Verde;Canteiro A;5;8;90");
    expect(csv).not.toContain("pessoa");
    expect(csv).not.toContain("Nome Pessoal");
    expect(csv).not.toContain("Outra Pessoa");
  });

  it("combina KPIs e tabelas em um arquivo completo com apenas um BOM", () => {
    const kpi = {
      valorPrincipal: "12",
      subtitulo: "unidades",
      detalheDestaque: "Estável",
      rodapeFonte: "Registros",
    };
    const kpis: KpisRelatorio = {
      colheitaTotal: kpi,
      biodiversidadeAtiva: kpi,
      mudasDistribuidas: kpi,
      sanidadeVegetal: kpi,
    };
    const consolidado = {
      porCanteiro: [],
      porEspecie: [],
      porGrupo: [],
    };

    const csv = serializarRelatorioCompletoCSV(kpis, consolidado);

    expect(csv.match(/\uFEFF/g)).toHaveLength(1);
    expect(csv).toContain("Colheita Total;12;unidades;Estável;-;-;Registros");
    expect(csv).toContain("Consolidado por Canteiro");
    expect(csv).toContain("Consolidado por Espécie");
    expect(csv).toContain("Consolidado por Grupo");
    expect(relatorioCompletoCSVTemRegistros(kpis, consolidado)).toBe(true);

    expect(
      relatorioCompletoCSVTemRegistros(
        {
          colheitaTotal: {
            ...kpi,
            valorPrincipal: "—",
          },
          biodiversidadeAtiva: {
            ...kpi,
            valorPrincipal: "—",
          },
          mudasDistribuidas: {
            ...kpi,
            valorPrincipal: "—",
          },
          sanidadeVegetal: {
            ...kpi,
            valorPrincipal: "—",
          },
        },
        {
          ...consolidado,
          porGrupo: [
            {
              grupoId: 4,
              grupo: "Grupo Flores",
              canteiro: "Canteiro B",
              integrantes: 2,
              plantasSobCuidado: 10,
              sanidadePercentual: 100,
            },
          ],
        }
      )
    ).toBe(true);
  });
});

describe("metadados da exportação CSV", () => {
  const contextoRelatorio: ContextoMetadadosRelatorioCSV = {
    metadados: {
      titulo: "Prestação de Contas e Relatórios",
      subtitulo: "Consolidação institucional.",
      selo: "Selo: PLS/UFRN",
      avisoDemonstrativo: "Dados reais; histórico demonstrativo.",
      fonteAtual: "hibrido",
      geradoEm: "2026-12-09T15:05:06.000Z",
    },
    filtrosAtivos: {
      periodo: "2025.1",
      canteiroId: "entorno",
      grupoId: "1",
    },
    opcoesFiltro: {
      periodos: [{ valor: "2025.1", rotulo: "Semestre 2025.1" }],
      canteiros: [
        { valor: "entorno", rotulo: "Fora de canteiros (entorno)" },
      ],
      grupos: [{ valor: "1", rotulo: "Folhosas" }],
    },
  };

  it("inclui título institucional, emissão, rótulos de filtros e natureza da fonte", () => {
    const csv = serializarMetadadosRelatorioCSV(contextoRelatorio, {
      recorte: "Indicadores resumidos (KPIs)",
      busca: "Tomate",
      escopoBusca: "nenhuma",
    });

    expect(csv.startsWith("\uFEFF")).toBe(true);
    expect(csv).toContain("Instituição / Programa;PLS/UFRN");
    expect(csv).toContain(
      "Relatório;Prestação de Contas e Relatórios"
    );
    expect(csv).toContain("Selo;Selo: PLS/UFRN");
    expect(csv).toContain("Recorte;Indicadores resumidos (KPIs)");
    expect(csv).toContain(
      "Data/hora de emissão (Brasília);09/12/2026, 12:05:06"
    );
    expect(csv).toContain("Período aplicado;Semestre 2025.1");
    expect(csv).toContain(
      "Canteiro / Entorno aplicado;Fora de canteiros (entorno)"
    );
    expect(csv).toContain("Grupo aplicado;Folhosas");
    expect(csv).toContain(
      "Busca textual;Não aplicada aos KPIs (termo informado: Tomate)"
    );
    expect(csv).toContain(
      "Natureza dos dados;Híbrido (Supabase e séries demonstrativas)"
    );
    expect(csv).toContain("Dados reais; histórico demonstrativo.");
  });

  it("aplica a busca às tabelas e prefixa os dados sem duplicar o BOM", () => {
    const csv = adicionarMetadadosRelatorioCSV(
      "\uFEFFCanteiro;Plantas\r\nCanteiro A;10",
      contextoRelatorio,
      {
        recorte: "Consolidado geral",
        busca: "Canteiro A",
        escopoBusca: "tabelas",
      }
    );

    expect(csv.match(/\uFEFF/g)).toHaveLength(1);
    expect(csv).toContain(
      'Busca textual;"Aplicada às tabelas; não aplicada aos KPIs: Canteiro A"'
    );
    expect(csv).toContain("\r\n\r\nCanteiro;Plantas\r\nCanteiro A;10");
  });

  it("usa a data local de emissão no nome semântico do arquivo", () => {
    expect(formatarDataHoraEmissaoCSV("2026-12-09T15:05:06.000Z")).toBe(
      "09/12/2026, 12:05:06"
    );
    expect(formatarDataArquivoCSV("2026-12-09T15:05:06.000Z")).toBe(
      "2026-12-09"
    );
    expect(
      nomearArquivoRelatorioCSV(
        "aba-por-canteiro",
        "2026-12-09T15:05:06.000Z"
      )
    ).toBe("relatorio-pls-ufrn_aba-por-canteiro_2026-12-09.csv");
  });

  it("nomeia os recortes das três abas, dos KPIs e do consolidado geral", () => {
    const recortes: Array<[RecorteExportacaoCSV, string]> = [
      ["aba-por-canteiro", "aba-por-canteiro"],
      ["aba-por-especie", "aba-por-especie"],
      ["aba-por-grupo", "aba-por-grupo"],
      ["indicadores-resumidos", "indicadores-resumidos"],
      ["consolidado-geral", "consolidado-geral"],
    ];

    for (const [recorte, trechoEsperado] of recortes) {
      expect(
        nomearArquivoRelatorioCSV(
          recorte,
          "2026-12-09T15:05:06.000Z"
        )
      ).toContain(`_${trechoEsperado}_2026-12-09.csv`);
    }
  });
});
