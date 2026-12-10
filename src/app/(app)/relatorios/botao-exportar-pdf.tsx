"use client";

import { FileText } from "lucide-react";
import { Button } from "@/components/ui/button";
import { formatarDataArquivoCSV } from "@/lib/relatorios/export-csv";

export function BotaoExportarPDF({ geradoEm }: { geradoEm: string }) {
  function imprimir() {
    const html = document.documentElement;
    const tituloOriginal = document.title;
    const estavaEscuro = html.classList.contains("dark");

    document.title = `relatorio-pls-ufrn_${formatarDataArquivoCSV(geradoEm)}`;
    if (estavaEscuro) {
      html.classList.remove("dark");
    }

    const restaurar = () => {
      document.title = tituloOriginal;
      if (estavaEscuro) {
        html.classList.add("dark");
      }
    };

    window.addEventListener("afterprint", restaurar, { once: true });
    window.print();
  }

  return (
    <Button
      variant="default"
      size="sm"
      type="button"
      className="print:hidden"
      onClick={imprimir}
    >
      <FileText aria-hidden="true" />
      Exportar PDF
    </Button>
  );
}