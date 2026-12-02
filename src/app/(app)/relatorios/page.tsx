import { BarChart3, Download, FileText } from "lucide-react";
import type { Metadata } from "next";
import Link from "next/link";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Separator } from "@/components/ui/separator";
import { obterRelatorioInstitucional } from "@/lib/relatorios/service";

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

  const cartoesKpi = [
    { titulo: "Colheita Total", dados: relatorio.kpis.colheitaTotal },
    { titulo: "Biodiversidade Ativa", dados: relatorio.kpis.biodiversidadeAtiva },
    { titulo: "Mudas Distribuídas", dados: relatorio.kpis.mudasDistribuidas },
    { titulo: "Sanidade Vegetal", dados: relatorio.kpis.sanidadeVegetal },
  ];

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

      <section aria-label="Filtros do relatório" className="space-y-1.5">
        <form method="GET" className="flex flex-wrap items-center gap-3">
          <select
            name="periodo"
            defaultValue={relatorio.filtrosAtivos.periodo}
            aria-label="Período"
            className="h-9 rounded-md border border-input bg-background px-3 text-sm text-foreground shadow-xs outline-none focus-visible:border-ring focus-visible:ring-[3px] focus-visible:ring-ring/50"
          >
            {relatorio.opcoesFiltro.periodos.map((opcao) => (
              <option key={opcao.valor} value={opcao.valor}>
                Período: {opcao.rotulo}
              </option>
            ))}
          </select>

          <select
            name="canteiro"
            defaultValue={relatorio.filtrosAtivos.canteiroId}
            aria-label="Canteiro"
            className="h-9 rounded-md border border-input bg-background px-3 text-sm text-foreground shadow-xs outline-none focus-visible:border-ring focus-visible:ring-[3px] focus-visible:ring-ring/50"
          >
            {relatorio.opcoesFiltro.canteiros.map((opcao) => (
              <option key={opcao.valor} value={opcao.valor}>
                Canteiro: {opcao.rotulo}
              </option>
            ))}
          </select>

          <select
            name="grupo"
            defaultValue={relatorio.filtrosAtivos.grupoId}
            aria-label="Grupo"
            className="h-9 rounded-md border border-input bg-background px-3 text-sm text-foreground shadow-xs outline-none focus-visible:border-ring focus-visible:ring-[3px] focus-visible:ring-ring/50"
          >
            {relatorio.opcoesFiltro.grupos.map((opcao) => (
              <option key={opcao.valor} value={opcao.valor}>
                Grupo: {opcao.rotulo}
              </option>
            ))}
          </select>

          <Button variant="secondary" size="default" type="submit">
            Aplicar
          </Button>

          <Button variant="link" size="sm" asChild className="px-1 text-xs">
            <Link href="/relatorios">Limpar filtros</Link>
          </Button>
        </form>

        <p className="text-xs text-muted-foreground">
          Canteiro inclui a opção &quot;Fora de canteiros (entorno)&quot;
        </p>
      </section>

      <section aria-label="Indicadores principais" className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
        {cartoesKpi.map((cartao) => (
          <Card key={cartao.titulo} className="justify-between gap-3 py-5">
            <CardContent className="space-y-1 px-5">
              <p className="text-xs font-medium text-muted-foreground">{cartao.titulo}</p>
              <p className="text-2xl font-bold tracking-tight">{cartao.dados.valorPrincipal}</p>
              <p className="text-xs text-muted-foreground">{cartao.dados.subtitulo}</p>
              <p className="pt-1 text-xs font-medium text-primary">{cartao.dados.detalheDestaque}</p>
            </CardContent>
            <div className="px-5">
              <Separator className="mb-2" />
              <p className="text-[11px] text-muted-foreground">{cartao.dados.rodapeFonte}</p>
            </div>
          </Card>
        ))}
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
                {relatorio.consolidado.porCanteiro.map((linha) => (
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
                ))}
              </tbody>
            </table>
          </div>
        </CardContent>
      </Card>
    </div>
  );
}