"use client";

import { FileText } from "lucide-react";
import { Button } from "@/components/ui/button";
import { formatarDataArquivoCSV } from "@/lib/relatorios/export-csv";

export function BotaoExportarPDF({ geradoEm }: { geradoEm: string }) {
  function imprimir() {
    const tituloOriginal = document.title;
    document.title = `relatorio-pls-ufrn_${formatarDataArquivoCSV(geradoEm)}`;
    window.addEventListener(
      "afterprint",
      () => {
        document.title = tituloOriginal;
      },
      { once: true }
    );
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
