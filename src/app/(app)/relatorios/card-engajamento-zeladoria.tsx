import { AlertTriangle } from "lucide-react";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Separator } from "@/components/ui/separator";
import type { RelatorioInstitucionalDTO } from "@/types/relatorios";

interface CardEngajamentoZeladoriaProps {
  dados: RelatorioInstitucionalDTO["engajamentoZeladoria"];
}

export function CardEngajamentoZeladoria({
  dados,
}: CardEngajamentoZeladoriaProps) {
  const { grupos, canteirosSemResponsavel, totalIntegrantes } = dados;

  const maiorIntegrantes = Math.max(
    0,
    ...grupos.map((grupo) => grupo.integrantes)
  );

  const qtdSemResponsavel = canteirosSemResponsavel.length;

  return (
    <Card className="justify-between gap-4 py-5 shadow-xs lg:col-span-5 print:col-span-5 print:py-4">
      <CardHeader className="space-y-1 px-5">
        <CardTitle className="text-base">Engajamento e Zeladoria</CardTitle>
        <CardDescription className="text-xs">
          Integrantes e canteiros por grupo • exemplo fictício
        </CardDescription>
      </CardHeader>

      <CardContent className="flex-1 space-y-4 px-5">
        {grupos.length === 0 ? (
          <div className="flex h-32 items-center justify-center rounded-lg border border-dashed px-4 text-center text-sm text-muted-foreground">
            Nenhum grupo vinculado ao recorte selecionado.
          </div>
        ) : (
          <div className="space-y-2.5">
            <div className="grid grid-cols-[minmax(5.5rem,6.75rem)_1fr_3.75rem] items-center gap-2.5 text-[11px] font-medium text-muted-foreground">
              <span>Grupo</span>
              <span>Integrantes</span>
              <span className="text-right">Canteiros</span>
            </div>

            <div
              role="img"
              aria-label="Distribuição de integrantes e canteiros por grupo"
              className="space-y-3"
            >
              {grupos.map((item) => {
                const larguraBarra =
                  item.integrantes > 0 && maiorIntegrantes > 0
                    ? Math.max(
                        6,
                        Number(
                          ((item.integrantes / maiorIntegrantes) * 100).toFixed(
                            1
                          )
                        )
                      )
                    : 0;

                return (
                  <div
                    key={item.grupoId}
                    className="grid grid-cols-[minmax(5.5rem,6.75rem)_1fr_3.75rem] items-center gap-2.5 text-xs"
                  >
                    <span
                      title={item.grupo}
                      className="truncate font-medium text-foreground"
                    >
                      {item.grupo}
                    </span>

                    <div className="flex items-center gap-2">
                      <div className="h-2 flex-1 overflow-hidden rounded-full bg-muted/60">
                        <div
                          style={{ width: `${larguraBarra}%` }}
                          className="h-full rounded-full bg-primary transition-all duration-300"
                        />
                      </div>
                      <span className="w-5 text-right font-semibold tabular-nums text-foreground">
                        {item.integrantes}
                      </span>
                    </div>

                    <span className="text-right tabular-nums text-muted-foreground">
                      {item.canteiros}
                    </span>
                  </div>
                );
              })}
            </div>
          </div>
        )}

        {qtdSemResponsavel > 0 && (
         <div
          role="status"
          className="flex items-start gap-2.5 rounded-lg border border-amber-500/30 bg-amber-500/10 px-3 py-2.5 text-xs text-amber-950 dark:border-amber-400/30 dark:bg-amber-400/10 dark:text-amber-200 print:break-inside-avoid print:border-amber-500/40 print:bg-amber-50 print:text-amber-950"
        >
          <AlertTriangle
            className="mt-0.5 size-4 shrink-0 text-amber-600 dark:text-amber-400 print:text-amber-700"
            aria-hidden="true"
          />
            <span>
              <strong className="font-semibold tabular-nums">
                {qtdSemResponsavel}{" "}
                {qtdSemResponsavel === 1
                  ? "canteiro sem responsável"
                  : "canteiros sem responsável"}
              </strong>{" "}
              — {canteirosSemResponsavel.join(", ")}
            </span>
          </div>
        )}
      </CardContent>

      <div className="space-y-3">
        <Separator />
        <div className="space-y-0.5 px-5 text-xs text-muted-foreground">
          <p className="tabular-nums">
            {totalIntegrantes}{" "}
            {totalIntegrantes === 1 ? "integrante" : "integrantes"} • somente
            dados agregados
          </p>
          <p>Valores fictícios • nenhuma informação pessoal</p>
        </div>
      </div>
    </Card>
  );
}