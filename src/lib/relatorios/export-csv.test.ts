import { describe, expect, it } from "vitest";
import {
  serializarConsolidadoCompletoCSV,
  serializarRelatorioCompletoCSV,
  serializarResumoKpisCSV,
  serializarTabelaAtivaConsolidadoCSV,
  kpisCSVTemRegistros,
  relatorioCompletoCSVTemRegistros,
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
