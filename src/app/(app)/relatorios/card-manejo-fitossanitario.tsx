import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Separator } from "@/components/ui/separator";
import type { RelatorioInstitucionalDTO } from "@/types/relatorios";

interface CardManejoFitossanitarioProps {
  dados: RelatorioInstitucionalDTO["manejoFitossanitario"];
}

function formatarPercentual(valor: number): string {
  return `${valor.toFixed(1).replace(".", ",")}%`;
}

export function CardManejoFitossanitario({
  dados,
}: CardManejoFitossanitarioProps) {
  const {
    pragas,
    totalAtivas,
    totalResolvidas,
    totalTratadas,
    totalMonitoradas,
    eficaciaPastas,
  } = dados;

  const maiorOcorrencia = Math.max(
    0,
    ...pragas.flatMap((item) => [item.ativas, item.resolvidas])
  );

  const semDadosPragas = pragas.length === 0 || maiorOcorrencia === 0;
  const semDadosPastas = eficaciaPastas.length === 0;
  const totalOcorrencias = totalAtivas + totalResolvidas;

  return (
    <Card className="justify-between gap-4 py-5 shadow-xs lg:col-span-7 print:col-span-7 print:py-4">
      <CardHeader className="space-y-1 px-5 print:px-4">
        <CardTitle className="text-base">Manejo Fitossanitário</CardTitle>
        <CardDescription className="text-xs">
          Ocorrências e eficácia das pastas • dados fictícios
        </CardDescription>
      </CardHeader>

      <CardContent className="flex-1 px-5 print:px-4">
        {semDadosPragas && semDadosPastas ? (
          <div className="flex h-44 items-center justify-center rounded-lg border border-dashed px-4 text-center text-sm text-muted-foreground">
            Sem ocorrências fitossanitárias ou aplicações registradas para este recorte.
          </div>
        ) : (
          <div className="grid gap-6 md:grid-cols-2 print:grid-cols-2 print:gap-4">
            <div className="space-y-3">
              <div className="space-y-1.5">
                <h3 className="text-xs font-semibold text-foreground">
                  Pragas ativas x resolvidas
                </h3>
                <div className="flex items-center gap-4 text-xs text-muted-foreground">
                  <span className="inline-flex items-center gap-1.5">
                    <span
                      className="size-2 rounded-full bg-destructive"
                      aria-hidden="true"
                    />
                    Ativas
                  </span>
                  <span className="inline-flex items-center gap-1.5">
                    <span
                      className="size-2 rounded-full bg-primary"
                      aria-hidden="true"
                    />
                    Resolvidas
                  </span>
                </div>
              </div>

              {semDadosPragas ? (
                <p className="rounded-md border border-dashed p-3 text-xs text-muted-foreground">
                  Nenhuma ocorrência de praga no filtro atual.
                </p>
              ) : (
                <div
                  role="img"
                  aria-label="Comparativo de pragas ativas e resolvidas"
                  className="space-y-3"
                >
                  {pragas.map((item) => {
                    const larguraAtivas =
                      item.ativas > 0
                        ? Math.max(
                            3,
                            Number(
                              ((item.ativas / maiorOcorrencia) * 100).toFixed(1)
                            )
                          )
                        : 0;
                    const larguraResolvidas =
                      item.resolvidas > 0
                        ? Math.max(
                            3,
                            Number(
                              ((item.resolvidas / maiorOcorrencia) * 100).toFixed(
                                1
                              )
                            )
                          )
                        : 0;

                    return (
                      <div
                        key={item.praga}
                        className="grid grid-cols-[minmax(5.25rem,6.25rem)_1fr_3.5rem] items-center gap-2.5 text-xs print:grid-cols-[minmax(4.25rem,5rem)_1fr_2.75rem] print:gap-1.5 print:break-inside-avoid"
                      >
                        <span
                          title={item.praga}
                          className="truncate text-muted-foreground"
                        >
                          {item.praga}
                        </span>

                        <div className="space-y-1">
                          <div className="h-1.5 w-full overflow-hidden rounded-full bg-muted/60">
                            <div
                              style={{ width: `${larguraAtivas}%` }}
                              className="h-full rounded-full bg-destructive transition-all duration-300"
                            />
                          </div>
                          <div className="h-1.5 w-full overflow-hidden rounded-full bg-muted/60">
                            <div
                              style={{ width: `${larguraResolvidas}%` }}
                              className="h-full rounded-full bg-primary transition-all duration-300"
                            />
                          </div>
                        </div>

                        <span className="text-right text-[11px] tabular-nums text-muted-foreground">
                          <strong className="font-medium text-foreground">
                            {item.ativas}
                          </strong>{" "}
                          / {item.resolvidas}
                        </span>
                      </div>
                    );
                  })}
                </div>
              )}
            </div>

            <div className="space-y-3">
              <h3 className="text-xs font-semibold text-foreground">
                Eficácia por pasta
              </h3>

              {semDadosPastas ? (
                <p className="rounded-md border border-dashed p-3 text-xs text-muted-foreground">
                  Nenhuma aplicação de pasta vinculada a infestações neste recorte.
                </p>
              ) : (
                <div
                  role="img"
                  aria-label="Percentual de eficácia por pasta aplicada"
                  className="space-y-3"
                >
                  {eficaciaPastas.map((item) => {
                    const larguraEficacia = Math.min(
                      100,
                      Math.max(0, item.percentualEficacia)
                    );

                    return (
                      <div
                        key={item.pasta}
                        className="space-y-1.5 text-xs print:break-inside-avoid"
                      >
                        <div className="flex items-baseline justify-between gap-2">
                          <span
                            title={`${item.pasta} (${item.resolvidas}/${item.tratadas})`}
                            className="truncate text-muted-foreground"
                          >
                            {item.pasta}{" "}
                            <span className="tabular-nums">
                              ({item.resolvidas}/{item.tratadas})
                            </span>
                          </span>
                          <span className="shrink-0 font-semibold tabular-nums text-foreground">
                            {formatarPercentual(item.percentualEficacia)}
                          </span>
                        </div>

                        <div className="h-2 w-full overflow-hidden rounded-full bg-muted/60">
                          <div
                            style={{ width: `${larguraEficacia}%` }}
                            className="h-full rounded-full bg-primary transition-all duration-300"
                          />
                        </div>
                      </div>
                    );
                  })}
                </div>
              )}
            </div>
          </div>
        )}
      </CardContent>

      <div className="space-y-3">
        <Separator />
        <div className="space-y-0.5 px-5 text-xs text-muted-foreground print:px-4">
          <p className="tabular-nums">
            {totalAtivas} {totalAtivas === 1 ? "ativa" : "ativas"} •{" "}
            {totalResolvidas}{" "}
            {totalResolvidas === 1 ? "resolvida" : "resolvidas"}
          </p>
          <p className="tabular-nums">
            {totalTratadas} {totalTratadas === 1 ? "tratada" : "tratadas"} •{" "}
            {totalMonitoradas}{" "}
            {totalMonitoradas === 1 ? "monitorada" : "monitoradas"} •{" "}
            {totalOcorrencias} ocorrências fictícias
          </p>
        </div>
      </div>
    </Card>
  );
}