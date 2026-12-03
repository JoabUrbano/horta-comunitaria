import { BarChart3, Download, FileText } from "lucide-react";
import type { Metadata } from "next";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { obterRelatorioInstitucional } from "@/lib/relatorios/service";
import { BarraFiltrosRelatorio } from "./barra-filtros-relatorio";
import { CardEngajamentoZeladoria } from "./card-engajamento-zeladoria";
import { CardManejoFitossanitario } from "./card-manejo-fitossanitario";
import { GraficoBarrasHorizontais } from "./grafico-barras-horizontais";
import { GraficoCultivoAtivo } from "./grafico-cultivo-ativo";
import { GraficoProducaoRelatorio } from "./grafico-producao-relatorio";
import { GraficoTopEspeciesRetiradas } from "./grafico-top-especies-retiradas";
import { GridKpisRelatorio } from "./grid-kpis-relatorio";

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
    "mock"
  );

  return (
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
            <Badge variant="secondary" className="bg-primary/15 text-primary hover:bg-primary/20">
              {relatorio.metadados.selo}
            </Badge>
            <span className="text-xs text-muted-foreground">
              {relatorio.metadados.avisoDemonstrativo}
            </span>
          </div>
        </div>

        <div className="flex items-center gap-2">
          <Button variant="outline" size="sm" type="button">
            <Download />
            CSV
          </Button>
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

      <section aria-label="Gráficos principais" className="grid gap-4 lg:grid-cols-12">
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

        <GraficoTopEspeciesRetiradas dados={relatorio.topEspeciesRetiradas} />
      </section>

      <section
        aria-label="Manejo fitossanitário e engajamento"
        className="grid gap-4 lg:grid-cols-12"
      >
        <CardManejoFitossanitario dados={relatorio.manejoFitossanitario} />

        <CardEngajamentoZeladoria dados={relatorio.engajamentoZeladoria} />
      </section>

      <Card className="gap-4 py-5">
        <CardHeader className="px-5">
          <div className="flex flex-wrap items-baseline gap-3">
            <CardTitle className="text-base">Consolidado Institucional</CardTitle>
            <CardDescription className="text-xs">
              Histórico e exemplo operacional fictício
            </CardDescription>
          </div>
        </CardHeader>

        <CardContent className="px-5">
          <div className="overflow-x-auto">
            <table className="w-full text-left text-sm">
              <thead>
                <tr className="border-b text-xs text-muted-foreground">
                  <th className="pb-2.5 font-medium">Canteiro</th>
                  <th className="pb-2.5 font-medium">Grupo Responsável</th>
                  <th className="pb-2.5 text-right font-medium">Área (m²)</th>
                  <th className="pb-2.5 text-right font-medium">Plantas</th>
                  <th className="pb-2.5 text-right font-medium">Colheita (kg)</th>
                  <th className="pb-2.5 text-right font-medium">Sanidade (%)</th>
                </tr>
              </thead>
              <tbody className="divide-y">
                {relatorio.consolidado.porCanteiro.length === 0 ? (
                  <tr>
                    <td colSpan={6} className="py-6 text-center text-sm text-muted-foreground">
                      Nenhum registro encontrado para a combinação de filtros selecionada.
                    </td>
                  </tr>
                ) : (
                  relatorio.consolidado.porCanteiro.map((linha) => (
                    <tr key={linha.canteiro}>
                      <td className="py-2.5 font-medium">{linha.canteiro}</td>
                      <td className="py-2.5 text-muted-foreground">{linha.grupoResponsavel}</td>
                      <td className="py-2.5 text-right text-muted-foreground">
                        {linha.areaM2 !== null ? linha.areaM2.toFixed(2).replace(".", ",") : "—"}
                      </td>
                      <td className="py-2.5 text-right">{linha.plantas}</td>
                      <td className="py-2.5 text-right text-muted-foreground">
                        {linha.colheitaKg !== null ? linha.colheitaKg.toFixed(1).replace(".", ",") : "—"}
                      </td>
                      <td className="py-2.5 text-right">
                        {linha.sanidadePercentual.toFixed(1).replace(".", ",")}%
                      </td>
                    </tr>
                  ))
                )}
              </tbody>
            </table>
          </div>
        </CardContent>
      </Card>
    </div>
  );
}