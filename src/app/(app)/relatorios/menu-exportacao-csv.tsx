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
  kpisCSVTemRegistros,
  relatorioCompletoCSVTemRegistros,
  serializarRelatorioCompletoCSV,
  serializarResumoKpisCSV,
  serializarTabelaAtivaConsolidadoCSV,
} from "@/lib/relatorios/export-csv";
import type { KpisRelatorio, RelatorioInstitucionalDTO } from "@/types/relatorios";
import {
  ABAS_CONSOLIDADO,
  useEstadoConsolidadoInstitucional,
} from "./estado-consolidado-institucional";

type ConsolidadoDTO = RelatorioInstitucionalDTO["consolidado"];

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
  consolidado,
}: {
  kpis: KpisRelatorio;
  consolidado: ConsolidadoDTO;
}) {
  const [feedback, setFeedback] = useState("");
  const { abaAtiva, tabelaAtiva } = useEstadoConsolidadoInstitucional();
  const rotuloAba =
    ABAS_CONSOLIDADO.find((aba) => aba.id === abaAtiva)?.rotulo ??
    "Por Canteiro";
  const indicadoresDisponiveis = kpisCSVTemRegistros(kpis);
  const relatorioCompletoDisponivel = relatorioCompletoCSVTemRegistros(
    kpis,
    consolidado
  );

  function baixar(conteudo: string, nomeArquivo: string, descricao: string) {
    iniciarDownloadCSV(conteudo, nomeArquivo);
    setFeedback(`Download iniciado: ${descricao}.`);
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
                `relatorio-${abaAtiva}.csv`,
                `aba atual (${rotuloAba})`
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
                "relatorio-indicadores.csv",
                "indicadores resumidos"
              )
            }
          >
            Indicadores resumidos (KPIs)
          </DropdownMenuItem>
          <DropdownMenuItem
            disabled={!relatorioCompletoDisponivel}
            onSelect={() =>
              baixar(
                serializarRelatorioCompletoCSV(kpis, consolidado),
                "relatorio-completo.csv",
                "relatório completo"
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
