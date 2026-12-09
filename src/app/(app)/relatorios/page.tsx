import { BarChart3, FileText } from "lucide-react";
import type { Metadata } from "next";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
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

export const metadata: Metadata = { title: "Relatórios · Horta Comunitária" };

function extrairParametro(valor: string | string[] | undefined, padrao: string): string {
  if (Array.isArray(valor)) {
    return valor[0] || padrao;
  }
  return valor || padrao;
}

export default async function PaginaRelatorios({ searchParams }: PageProps<"/relatorios">) {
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
      <div className="space-y-6">
        <header className="flex flex-col gap-4 sm:flex-row sm:items-start sm:justify-between">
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
            <Button variant="default" size="sm" type="button">
              <FileText />
              Exportar PDF
            </Button>
          </div>
        </header>

        <BarraFiltrosRelatorio
          filtrosAtivos={relatorio.filtrosAtivos}
          opcoes={relatorio.opcoesFiltro}
        />

        <GridKpisRelatorio kpis={relatorio.kpis} />

        <section
          aria-label="Gráficos principais"
          className="grid gap-4 lg:grid-cols-12"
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
          className="grid gap-4 lg:grid-cols-3"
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
          className="grid gap-4 lg:grid-cols-12"
        >
          <CardManejoFitossanitario dados={relatorio.manejoFitossanitario} />

          <CardEngajamentoZeladoria dados={relatorio.engajamentoZeladoria} />
        </section>

        <ConsolidadoInstitucional />
      </div>
    </ProvedorEstadoConsolidadoInstitucional>
  );
}