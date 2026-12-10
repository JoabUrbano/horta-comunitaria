import { BarChart3 } from "lucide-react";
import type { Metadata } from "next";
import { Suspense } from "react";
import { Badge } from "@/components/ui/badge";
import { formatarDataHoraEmissaoCSV } from "@/lib/relatorios/export-csv";
import { obterRelatorioInstitucional } from "@/lib/relatorios/service";
import { BarraFiltrosRelatorio } from "./barra-filtros-relatorio";
import { CardEngajamentoZeladoria } from "./card-engajamento-zeladoria";
import { CardManejoFitossanitario } from "./card-manejo-fitossanitario";
import { ConsolidadoInstitucional } from "./consolidado-institucional";
import { GraficoBarrasHorizontais } from "./grafico-barras-horizontais";
import { GraficoCultivoAtivo } from "./grafico-cultivo-ativo";
import { GraficoProducaoRelatorio } from "./grafico-producao-relatorio";
import { GraficoTopEspeciesRetiradas } from "./grafico-top-especies-retiradas";
import { GridKpisRelatorio } from "./grid-kpis-relatorio";
import { ProvedorEstadoConsolidadoInstitucional } from "./estado-consolidado-institucional";
import { MenuExportacaoCSV } from "./menu-exportacao-csv";
import { BotaoExportarPDF } from "./botao-exportar-pdf";

export const metadata: Metadata = { title: "Relatórios · Horta Comunitária" };

function extrairParametro(valor: string | string[] | undefined, padrao: string): string {
  if (Array.isArray(valor)) {
    return valor[0] || padrao;
  }
  return valor || padrao;
}

function rotularOpcaoFiltro(
  opcoes: Array<{ valor: string; rotulo: string }>,
  valor: string
): string {
  return opcoes.find((opcao) => opcao.valor === valor)?.rotulo ?? valor;
}

export default function PaginaRelatorios({
  searchParams,
}: PageProps<"/relatorios">) {
  return (
    <Suspense
      fallback={
        <div role="status" className="p-6 text-sm text-muted-foreground">
          Carregando relatório...
        </div>
      }
    >
      <ConteudoRelatorios searchParams={searchParams} />
    </Suspense>
  );
}

async function ConteudoRelatorios({
  searchParams,
}: Pick<PageProps<"/relatorios">, "searchParams">) {
  const params = await searchParams;

  const relatorio = await obterRelatorioInstitucional(
    {
      periodo: extrairParametro(params.periodo, "historico"),
      canteiroId: extrairParametro(params.canteiro, "todos"),
      grupoId: extrairParametro(params.grupo, "todos"),
    },
    "hibrido"
  );

  return (
    <ProvedorEstadoConsolidadoInstitucional consolidado={relatorio.consolidado}>
      <div className="relatorio-impressao space-y-6 print:space-y-4">
        <header className="hidden space-y-3 border-b pb-4 print:block print:break-inside-avoid">
          <div className="flex items-start justify-between gap-6">
            <div>
              <p className="text-sm font-bold tracking-wide">PLS/UFRN</p>
              <p className="text-xs">{relatorio.metadados.selo}</p>
            </div>
            <p className="text-right text-xs">
              Gerado em:{" "}
              {formatarDataHoraEmissaoCSV(relatorio.metadados.geradoEm)}
            </p>
          </div>
          <h1 className="text-xl font-bold">{relatorio.metadados.titulo}</h1>
          <p className="text-sm">{relatorio.metadados.subtitulo}</p>
          <div className="grid grid-cols-3 gap-3 text-xs">
            <p>
              <strong>Período:</strong>{" "}
              {rotularOpcaoFiltro(
                relatorio.opcoesFiltro.periodos,
                relatorio.filtrosAtivos.periodo
              )}
            </p>
            <p>
              <strong>Canteiro / Entorno:</strong>{" "}
              {rotularOpcaoFiltro(
                relatorio.opcoesFiltro.canteiros,
                relatorio.filtrosAtivos.canteiroId
              )}
            </p>
            <p>
              <strong>Grupo:</strong>{" "}
              {rotularOpcaoFiltro(
                relatorio.opcoesFiltro.grupos,
                relatorio.filtrosAtivos.grupoId
              )}
            </p>
          </div>
          <p className="text-xs">{relatorio.metadados.avisoDemonstrativo}</p>
        </header>

        <header className="flex flex-col gap-4 sm:flex-row sm:items-start sm:justify-between print:hidden">
          <div className="space-y-2">
            <div className="flex items-center gap-3">
              <div className="flex size-10 items-center justify-center rounded-lg bg-primary/10 text-primary">
                <BarChart3 className="size-5" />
              </div>
              <div>
                <h1 className="text-2xl font-bold tracking-tight text-foreground">
                  {relatorio.metadados.titulo}
                </h1>
                <p className="text-sm text-muted-foreground">
                  {relatorio.metadados.subtitulo}
                </p>
              </div>
            </div>

            <div className="flex flex-wrap items-center gap-2 pt-1">
              <Badge
                variant="secondary"
                className="bg-primary/15 text-primary hover:bg-primary/20"
              >
                {relatorio.metadados.selo}
              </Badge>
              <span className="text-xs text-muted-foreground">
                {relatorio.metadados.avisoDemonstrativo}
              </span>
            </div>
          </div>

          <div className="flex items-start gap-2">
            <MenuExportacaoCSV
              kpis={relatorio.kpis}
              contextoRelatorio={{
                metadados: relatorio.metadados,
                filtrosAtivos: relatorio.filtrosAtivos,
                opcoesFiltro: relatorio.opcoesFiltro,
              }}
            />
            <BotaoExportarPDF geradoEm={relatorio.metadados.geradoEm} />
          </div>
        </header>

        <div className="print:hidden">
          <BarraFiltrosRelatorio
            filtrosAtivos={relatorio.filtrosAtivos}
            opcoes={relatorio.opcoesFiltro}
          />
        </div>

        <GridKpisRelatorio kpis={relatorio.kpis} />

        <section
          aria-label="Gráficos principais"
          className="grid gap-4 lg:grid-cols-12 print:grid-cols-[1.35fr_1fr] print:gap-3"
        >
          <GraficoProducaoRelatorio
            producaoSemestral={relatorio.producaoSemestral}
            porPartePlanta={relatorio.porPartePlanta}
            porDestino={relatorio.porDestino}
          />

          <GraficoCultivoAtivo cultivoAtivo={relatorio.cultivoAtivo} />
        </section>

        <section
          aria-label="Detalhamento de colheita e retiradas"
          className="grid gap-4 lg:grid-cols-3 print:grid-cols-3 print:gap-3"
        >
          <GraficoBarrasHorizontais
            titulo="Por Parte da Planta"
            subtitulo="Peso (kg) • distribuição fictícia"
            itens={relatorio.porPartePlanta}
            corBarra="var(--primary)"
          />

          <GraficoBarrasHorizontais
            titulo="Destino"
            subtitulo="Peso (kg) • distribuição fictícia"
            itens={relatorio.porDestino}
            corBarra="var(--chart-3)"
          />

          <GraficoTopEspeciesRetiradas
            dados={relatorio.topEspeciesRetiradas}
          />
        </section>

        <section
          aria-label="Manejo fitossanitário e engajamento"
          className="grid gap-4 lg:grid-cols-12 print:grid-cols-[1.35fr_1fr] print:gap-3"
        >
          <CardManejoFitossanitario dados={relatorio.manejoFitossanitario} />

          <CardEngajamentoZeladoria dados={relatorio.engajamentoZeladoria} />
        </section>

        <ConsolidadoInstitucional />
      </div>
    </ProvedorEstadoConsolidadoInstitucional>
  );
}