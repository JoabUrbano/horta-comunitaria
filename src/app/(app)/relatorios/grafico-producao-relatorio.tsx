"use client";

import { useId, useState } from "react";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { cn } from "@/lib/utils";
import type {
  DistribuicaoPesoItem,
  RelatorioInstitucionalDTO,
} from "@/types/relatorios";

type AbaProducao = "semestre" | "parte" | "destino";

interface GraficoProducaoRelatorioProps {
  producaoSemestral: RelatorioInstitucionalDTO["producaoSemestral"];
  porPartePlanta: DistribuicaoPesoItem[];
  porDestino: DistribuicaoPesoItem[];
}

interface PontoBarra {
  chave: string;
  rotulo: string;
  valorKg: number;
  detalheSecundario: string;
}

const ABAS: Array<{ id: AbaProducao; rotulo: string }> = [
  { id: "semestre", rotulo: "Por Semestre" },
  { id: "parte", rotulo: "Por Parte da Planta" },
  { id: "destino", rotulo: "Destino" },
];

function formatarKg(valor: number): string {
  return `${valor.toFixed(1).replace(".", ",")} kg`;
}

export function GraficoProducaoRelatorio({
  producaoSemestral,
  porPartePlanta,
  porDestino,
}: GraficoProducaoRelatorioProps) {
  const [abaAtiva, setAbaAtiva] = useState<AbaProducao>("semestre");
  const [indiceAtivo, setIndiceAtivo] = useState<number | null>(null);
  const baseId = useId();

  const pontos: PontoBarra[] = (() => {
    if (abaAtiva === "semestre") {
      return producaoSemestral.itens.map((item) => ({
        chave: item.semestre,
        rotulo: item.semestre,
        valorKg: item.colheitaKg,
        detalheSecundario: `${item.registrosRetirada} ${
          item.registrosRetirada === 1 ? "retirada" : "retiradas"
        }`,
      }));
    }

    const lista = abaAtiva === "parte" ? porPartePlanta : porDestino;
    const totalLista = lista.reduce((acc, item) => acc + item.pesoKg, 0);

    return lista.map((item) => {
      const percentual =
        totalLista > 0 ? Math.round((item.pesoKg / totalLista) * 100) : 0;
      return {
        chave: item.categoria,
        rotulo: item.categoria,
        valorKg: item.pesoKg,
        detalheSecundario: `${percentual}% do total`,
      };
    });
  })();

  const totalKgAba = pontos.reduce((acc, p) => acc + p.valorKg, 0);
  const maiorValor = Math.max(0, ...pontos.map((p) => p.valorKg));
  const corBarra =
    abaAtiva === "semestre"
      ? "var(--chart-1)"
      : abaAtiva === "parte"
        ? "var(--chart-2)"
        : "var(--chart-3)";

  const pontoDestacado =
    indiceAtivo !== null && pontos[indiceAtivo] ? pontos[indiceAtivo] : null;

  const subtituloAba =
    abaAtiva === "semestre"
      ? `${formatarKg(producaoSemestral.totalKg)} • ${producaoSemestral.totalRegistros} retiradas no recorte`
      : `${formatarKg(totalKgAba)} distribuídos em ${pontos.length} categorias`;

  return (
    <Card className="justify-between gap-4 py-5 shadow-xs lg:col-span-7 print:col-span-auto print:py-4">
      <CardHeader className="space-y-3 px-5 print:px-4">
        <div className="flex flex-col gap-3 sm:flex-row sm:items-start sm:justify-between">
          <div className="space-y-1">
            <CardTitle className="text-base">Produção por Semestre</CardTitle>
            <CardDescription className="text-xs">{subtituloAba}</CardDescription>
          </div>

          <div
            role="tablist"
            aria-label="Dimensão da produção"
            className="inline-flex w-fit flex-wrap items-center gap-1 rounded-lg bg-muted p-1 print:hidden"
          >
            {ABAS.map((aba) => {
              const selecionada = abaAtiva === aba.id;
              return (
                <button
                  key={aba.id}
                  id={`${baseId}-tab-${aba.id}`}
                  type="button"
                  role="tab"
                  aria-selected={selecionada}
                  aria-controls={`${baseId}-panel`}
                  onClick={() => {
                    setAbaAtiva(aba.id);
                    setIndiceAtivo(null);
                  }}
                  className={cn(
                    "rounded-md px-2.5 py-1 text-xs font-medium transition-all outline-none",
                    "focus-visible:ring-2 focus-visible:ring-ring",
                    selecionada
                      ? "bg-background text-foreground shadow-xs"
                      : "text-muted-foreground hover:text-foreground"
                  )}
                >
                  {aba.rotulo}
                </button>
              );
            })}
          </div>
        </div>

        <div className="flex min-h-5 items-center justify-between rounded-md bg-muted/50 px-3 py-1 text-xs print:hidden">
          {pontoDestacado ? (
            <>
              <span className="font-medium text-foreground">
                {pontoDestacado.rotulo}
              </span>
              <span className="tabular-nums text-muted-foreground">
                <strong className="font-semibold text-foreground">
                  {formatarKg(pontoDestacado.valorKg)}
                </strong>{" "}
                ({pontoDestacado.detalheSecundario})
              </span>
            </>
          ) : (
            <span className="text-muted-foreground">
              Passe o cursor ou selecione uma barra para ver os detalhes
            </span>
          )}
        </div>
      </CardHeader>

      <CardContent
        id={`${baseId}-panel`}
        role="tabpanel"
        aria-labelledby={`${baseId}-tab-${abaAtiva}`}
        className="px-5 print:px-4"
      >
        {pontos.length === 0 || maiorValor === 0 ? (
          <div className="flex h-56 items-center justify-center rounded-lg border border-dashed text-center text-sm text-muted-foreground">
            Sem dados de produção para a combinação de filtros selecionada.
          </div>
        ) : (
          <div className="space-y-2">
            <div
              role="img"
              aria-label={`Gráfico de barras de produção (${
                ABAS.find((a) => a.id === abaAtiva)?.rotulo
              })`}
              className="relative h-56 pt-6 print:h-44 print:pt-5"
            >
              {/* Linhas de referência horizontais */}
              <div
                aria-hidden="true"
                className="pointer-events-none absolute inset-x-0 top-6 bottom-0 flex flex-col justify-between print:top-5"
              >
                {[1, 0.5, 0].map((fator) => (
                  <div
                    key={fator}
                    className="flex items-center gap-2 border-b border-dashed border-border/70 last:border-solid"
                  >
                    <span className="w-11 shrink-0 text-right text-[10px] tabular-nums text-muted-foreground print:w-9">
                      {(maiorValor * fator).toFixed(1).replace(".", ",")}
                    </span>
                  </div>
                ))}
              </div>

              {/* Barras */}
              <div className="relative z-10 flex h-full items-end gap-2 pl-13 print:pl-11">
                {pontos.map((ponto, idx) => {
                  const alturaPercentual =
                    ponto.valorKg > 0
                      ? Math.max(4, (ponto.valorKg / maiorValor) * 100)
                      : 0;
                  const emFoco = indiceAtivo === idx;

                  return (
                    <button
                      key={ponto.chave}
                      type="button"
                      onMouseEnter={() => setIndiceAtivo(idx)}
                      onMouseLeave={() => setIndiceAtivo(null)}
                      onFocus={() => setIndiceAtivo(idx)}
                      onBlur={() => setIndiceAtivo(null)}
                      aria-label={`${ponto.rotulo}: ${formatarKg(ponto.valorKg)} (${ponto.detalheSecundario})`}
                      className="group flex h-full min-w-0 flex-1 flex-col items-center justify-end outline-none"
                    >
                      <span
                        className={cn(
                          "mb-1 text-[10px] font-medium tabular-nums transition-opacity print:opacity-100",
                          emFoco
                            ? "text-foreground opacity-100"
                            : "text-muted-foreground opacity-80 group-hover:opacity-100"
                        )}
                      >
                        {ponto.valorKg.toFixed(1).replace(".", ",")}
                      </span>
                      <div
                        style={{
                          height: `${alturaPercentual}%`,
                          backgroundColor: corBarra,
                        }}
                        className={cn(
                          "w-full max-w-11 rounded-t-md transition-all duration-200 print:opacity-100",
                          emFoco
                            ? "opacity-100 ring-2 ring-ring ring-offset-2 ring-offset-background"
                            : "opacity-85 group-hover:opacity-100"
                        )}
                      />
                    </button>
                  );
                })}
              </div>
            </div>

            {/* Rótulos do eixo X */}
            <div className="flex items-start gap-2 pl-13 print:pl-11">
              {pontos.map((ponto, idx) => (
                <div
                  key={ponto.chave}
                  title={ponto.rotulo}
                  className={cn(
                    "min-w-0 flex-1 truncate text-center text-[11px] print:text-[10px]",
                    indiceAtivo === idx
                      ? "font-medium text-foreground"
                      : "text-muted-foreground"
                  )}
                >
                  {ponto.rotulo}
                </div>
              ))}
            </div>
          </div>
        )}
      </CardContent>
    </Card>
  );
}