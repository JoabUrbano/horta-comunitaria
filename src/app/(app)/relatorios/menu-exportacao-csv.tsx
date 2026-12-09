"use client";

import { ChevronDown, Download } from "lucide-react";
import { useState } from "react";
import { Button } from "@/components/ui/button";
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
} from "@/components/ui/dropdown-menu";
import {
  adicionarMetadadosRelatorioCSV,
  nomearArquivoRelatorioCSV,
  kpisCSVTemRegistros,
  relatorioCompletoCSVTemRegistros,
  serializarRelatorioCompletoCSV,
  serializarResumoKpisCSV,
  serializarTabelaAtivaConsolidadoCSV,
  type ContextoMetadadosRelatorioCSV,
  type EscopoBuscaExportacaoCSV,
  type RecorteExportacaoCSV,
} from "@/lib/relatorios/export-csv";
import type { KpisRelatorio } from "@/types/relatorios";
import {
  ABAS_CONSOLIDADO,
  useEstadoConsolidadoInstitucional,
  type AbaConsolidado,
} from "./estado-consolidado-institucional";

const RECORTES_ABA: Record<AbaConsolidado, RecorteExportacaoCSV> = {
  canteiro: "aba-por-canteiro",
  especie: "aba-por-especie",
  grupo: "aba-por-grupo",
};

function iniciarDownloadCSV(conteudo: string, nomeArquivo: string): void {
  const arquivo = new Blob([conteudo], { type: "text/csv;charset=utf-8" });
  const url = URL.createObjectURL(arquivo);
  const link = document.createElement("a");

  link.href = url;
  link.download = nomeArquivo;
  document.body.appendChild(link);
  link.click();
  link.remove();
  window.setTimeout(() => URL.revokeObjectURL(url), 1000);
}

export function MenuExportacaoCSV({
  kpis,
  contextoRelatorio,
}: {
  kpis: KpisRelatorio;
  contextoRelatorio: ContextoMetadadosRelatorioCSV;
}) {
  const [feedback, setFeedback] = useState("");
  const {
    abaAtiva,
    tabelaAtiva,
    tabelasFiltradas,
    busca,
  } = useEstadoConsolidadoInstitucional();
  const rotuloAba =
    ABAS_CONSOLIDADO.find((aba) => aba.id === abaAtiva)?.rotulo ??
    "Por Canteiro";
  const indicadoresDisponiveis = kpisCSVTemRegistros(kpis);
  const relatorioCompletoDisponivel = relatorioCompletoCSVTemRegistros(
    kpis,
    tabelasFiltradas
  );

  function baixar(
    conteudo: string,
    recorte: RecorteExportacaoCSV,
    rotuloRecorte: string,
    escopoBusca: EscopoBuscaExportacaoCSV
  ) {
    const csvComMetadados = adicionarMetadadosRelatorioCSV(
      conteudo,
      contextoRelatorio,
      { recorte: rotuloRecorte, busca, escopoBusca }
    );
    const nomeArquivo = nomearArquivoRelatorioCSV(
      recorte,
      contextoRelatorio.metadados.geradoEm
    );
    iniciarDownloadCSV(csvComMetadados, nomeArquivo);
    setFeedback(`Download iniciado: ${rotuloRecorte}.`);
  }

  return (
    <div className="flex flex-col items-end gap-1">
      <DropdownMenu>
        <DropdownMenuTrigger asChild>
          <Button variant="outline" size="sm" type="button">
            <Download aria-hidden="true" />
            CSV
            <ChevronDown aria-hidden="true" />
          </Button>
        </DropdownMenuTrigger>
        <DropdownMenuContent align="end" className="w-64">
          <DropdownMenuItem
            disabled={tabelaAtiva.linhas.length === 0}
            onSelect={() =>
              baixar(
                serializarTabelaAtivaConsolidadoCSV(tabelaAtiva),
                RECORTES_ABA[abaAtiva],
                `Aba ativa — ${rotuloAba}`,
                "aba-ativa"
              )
            }
          >
            Aba atual da tabela ({rotuloAba})
          </DropdownMenuItem>
          <DropdownMenuItem
            disabled={!indicadoresDisponiveis}
            onSelect={() =>
              baixar(
                serializarResumoKpisCSV(kpis),
                "indicadores-resumidos",
                "Indicadores resumidos (KPIs)",
                "nenhuma"
              )
            }
          >
            Indicadores resumidos (KPIs)
          </DropdownMenuItem>
          <DropdownMenuItem
            disabled={!relatorioCompletoDisponivel}
            onSelect={() =>
              baixar(
                serializarRelatorioCompletoCSV(kpis, tabelasFiltradas),
                "consolidado-geral",
                "Consolidado geral (KPIs + tabelas)",
                "tabelas"
              )
            }
          >
            Relatório completo (KPIs + tabelas)
          </DropdownMenuItem>
        </DropdownMenuContent>
      </DropdownMenu>
      <span
        role="status"
        aria-live="polite"
        aria-atomic="true"
        className="min-h-4 whitespace-nowrap text-xs text-muted-foreground"
      >
        {feedback}
      </span>
    </div>
  );
}
