import {
  Card,
  CardContent,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Separator } from "@/components/ui/separator";
import type { RelatorioInstitucionalDTO } from "@/types/relatorios";

interface GraficoTopEspeciesRetiradasProps {
  dados: RelatorioInstitucionalDTO["topEspeciesRetiradas"];
  corRetiradas?: string;
  corMudas?: string;
}

export function GraficoTopEspeciesRetiradas({
  dados,
  corRetiradas = "var(--primary)",
  corMudas = "var(--chart-3)",
}: GraficoTopEspeciesRetiradasProps) {
  const {
    itens,
    outrasRetiradas,
    outrasMudas,
    totalRetiradas,
    totalMudas,
    totalEspecies,
  } = dados;

  const maiorValor = Math.max(
    0,
    ...itens.flatMap((item) => [item.retiradas, item.mudas])
  );

  return (
    <Card className="justify-between gap-4 py-5 shadow-xs">
      <CardHeader className="space-y-2 px-5">
        <CardTitle className="text-base">Top Espécies Retiradas</CardTitle>

        <div className="flex flex-wrap items-center justify-between gap-2 text-xs text-muted-foreground">
          <div className="flex items-center gap-3">
            <span className="inline-flex items-center gap-1.5">
              <span
                style={{ backgroundColor: corRetiradas }}
                className="size-2 rounded-full"
                aria-hidden="true"
              />
              Retiradas
            </span>
            <span className="inline-flex items-center gap-1.5">
              <span
                style={{ backgroundColor: corMudas }}
                className="size-2 rounded-full"
                aria-hidden="true"
              />
              Mudas
            </span>
          </div>

          <span>Quantidade • exemplo fictício</span>
        </div>
      </CardHeader>

      <CardContent className="flex-1 px-5 print:px-4">
        {itens.length === 0 || maiorValor === 0 ? (
          <div className="flex h-48 items-center justify-center rounded-lg border border-dashed px-4 text-center text-sm text-muted-foreground">
            Sem dados de retiradas para a combinação de filtros selecionada.
          </div>
        ) : (
          <div
            role="img"
            aria-label="Gráfico comparativo de retiradas e mudas por espécie"
            className="space-y-3.5 print:space-y-2.5"
          >
            {itens.map((item) => {
              const larguraRetiradas =
                item.retiradas > 0
                  ? Math.max(
                      3,
                      Number(((item.retiradas / maiorValor) * 100).toFixed(1))
                    )
                  : 0;
              const larguraMudas =
                item.mudas > 0
                  ? Math.max(
                      3,
                      Number(((item.mudas / maiorValor) * 100).toFixed(1))
                    )
                  : 0;

              return (
                <div
                  key={item.especie}
                  className="group grid grid-cols-[minmax(5.75rem,6.75rem)_1fr_2rem] items-center gap-2.5 text-xs print:grid-cols-[minmax(4.5rem,5.25rem)_1fr_1.75rem] print:gap-1.5 print:break-inside-avoid"
                >
                  <span
                    title={item.especie}
                    className="truncate font-medium text-foreground"
                  >
                    {item.especie}
                  </span>

                  <div className="space-y-1">
                    <div className="h-2 w-full overflow-hidden rounded-full bg-muted/60">
                      <div
                        style={{
                          width: `${larguraRetiradas}%`,
                          backgroundColor: corRetiradas,
                        }}
                        className="h-full rounded-full opacity-90 transition-all duration-300 group-hover:opacity-100 print:opacity-100"
                      />
                    </div>

                    <div className="h-2 w-full overflow-hidden rounded-full bg-muted/60">
                      <div
                        style={{
                          width: `${larguraMudas}%`,
                          backgroundColor: corMudas,
                        }}
                        className="h-full rounded-full opacity-90 transition-all duration-300 group-hover:opacity-100 print:opacity-100"
                      />
                    </div>
                  </div>

                  <div className="flex flex-col text-right text-[11px] leading-tight tabular-nums">
                    <span className="font-medium text-foreground">
                      {item.retiradas}
                    </span>
                    <span className="text-muted-foreground">{item.mudas}</span>
                  </div>
                </div>
              );
            })}
          </div>
        )}
      </CardContent>

      <div className="space-y-3">
        <Separator />
        <div className="space-y-0.5 px-5 text-xs text-muted-foreground">
          <p>
            Outros: {outrasRetiradas} retiradas • {outrasMudas} mudas
          </p>
          <p>
            Totais: {totalRetiradas} retiradas • {totalMudas} mudas em{" "}
            {totalEspecies} {totalEspecies === 1 ? "espécie" : "espécies"}
          </p>
        </div>
      </div>
    </Card>
  );
}