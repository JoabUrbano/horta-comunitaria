"use client";

import { Fence, Trees } from "lucide-react";
import { useState } from "react";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { cn } from "@/lib/utils";
import type { CultivoAtivoResumo } from "@/types/relatorios";

interface GraficoCultivoAtivoProps {
  cultivoAtivo: CultivoAtivoResumo;
}

const CORES_FATIAS = [
  "var(--chart-1)",
  "var(--chart-2)",
  "var(--chart-3)",
  "var(--chart-4)",
  "var(--chart-5)",
];

const RAIO = 54;
const CIRCUNFERENCIA = 2 * Math.PI * RAIO;

export function GraficoCultivoAtivo({ cultivoAtivo }: GraficoCultivoAtivoProps) {
  const [fatiaAtiva, setFatiaAtiva] = useState<number | null>(null);

  const { totalPlantas, emCanteiros, entorno, distribuicao } = cultivoAtivo;

  const percentualCanteiros =
    totalPlantas > 0 ? Math.round((emCanteiros / totalPlantas) * 100) : 0;
  const percentualEntorno =
    totalPlantas > 0 ? Math.max(0, 100 - percentualCanteiros) : 0;

  let deslocamentoAcumulado = 0;
  const segmentos = distribuicao.map((item, idx) => {
    const fracao = totalPlantas > 0 ? item.quantidade / totalPlantas : 0;
    const comprimento = fracao * CIRCUNFERENCIA;
    const offset = -deslocamentoAcumulado;
    deslocamentoAcumulado += comprimento;

    return {
      ...item,
      cor: CORES_FATIAS[idx % CORES_FATIAS.length],
      comprimento,
      offset,
    };
  });

  const itemEmFoco =
    fatiaAtiva !== null && segmentos[fatiaAtiva] ? segmentos[fatiaAtiva] : null;

  return (
    <Card className="justify-between gap-4 py-5 shadow-xs lg:col-span-5 print:col-span-auto print:py-4">
      <CardHeader className="space-y-1 px-5 print:px-4">
        <CardTitle className="text-base">Cultivo Ativo</CardTitle>
        <CardDescription className="text-xs">
          Distribuição por espécie e localização na horta
        </CardDescription>
      </CardHeader>

      <CardContent className="space-y-5 px-5 print:space-y-3 print:px-4">
        {/* Gráfico de rosca + legenda */}
        <div className="flex flex-col items-center gap-5 sm:flex-row sm:items-center print:flex-row print:items-center print:gap-3">
          <div className="relative size-40 shrink-0 print:size-24">
            <svg
              viewBox="0 0 160 160"
              role="img"
              aria-label={`Cultivo ativo: ${totalPlantas} plantas distribuídas por espécie`}
              className="size-full -rotate-90"
            >
              <circle
                cx="80"
                cy="80"
                r={RAIO}
                fill="none"
                stroke="var(--muted)"
                strokeWidth="22"
              />

              {totalPlantas > 0 &&
                segmentos.map((seg, idx) => {
                  if (seg.comprimento <= 0) return null;
                  const destacada = fatiaAtiva === idx;
                  return (
                    <circle
                      key={seg.especie}
                      cx="80"
                      cy="80"
                      r={RAIO}
                      fill="none"
                      stroke={seg.cor}
                      strokeWidth={destacada ? 25 : 22}
                      strokeDasharray={`${seg.comprimento} ${CIRCUNFERENCIA}`}
                      strokeDashoffset={seg.offset}
                      onMouseEnter={() => setFatiaAtiva(idx)}
                      onMouseLeave={() => setFatiaAtiva(null)}
                      className="cursor-pointer transition-all duration-200"
                    />
                  );
                })}
            </svg>

            <div className="pointer-events-none absolute inset-0 flex flex-col items-center justify-center px-4 text-center print:px-2">
              <span className="text-2xl font-bold tracking-tight tabular-nums text-foreground print:text-lg">
                {itemEmFoco ? itemEmFoco.quantidade : totalPlantas}
              </span>
              <span className="line-clamp-1 text-[11px] text-muted-foreground print:text-[9px]">
                {itemEmFoco
                  ? `${itemEmFoco.especie} (${itemEmFoco.percentual}%)`
                  : totalPlantas === 1
                    ? "planta ativa"
                    : "plantas ativas"}
              </span>
            </div>
          </div>

          <ul className="min-w-0 flex-1 space-y-2 text-xs print:space-y-1 print:text-[11px]">
            {segmentos.length === 0 || totalPlantas === 0 ? (
              <li className="text-muted-foreground">
                Nenhuma planta ativa para os filtros selecionados.
              </li>
            ) : (
              segmentos.map((seg, idx) => (
                <li key={seg.especie}>
                  <button
                    type="button"
                    onMouseEnter={() => setFatiaAtiva(idx)}
                    onMouseLeave={() => setFatiaAtiva(null)}
                    onFocus={() => setFatiaAtiva(idx)}
                    onBlur={() => setFatiaAtiva(null)}
                    className={cn(
                      "flex w-full items-center justify-between gap-2 rounded-md px-2 py-1 text-left transition-colors outline-none print:gap-1.5 print:px-0.5 print:py-0.5",
                      "focus-visible:ring-2 focus-visible:ring-ring",
                      fatiaAtiva === idx ? "bg-muted" : "hover:bg-muted/60"
                    )}
                  >
                    <span className="flex min-w-0 items-center gap-2 print:gap-1.5">
                      <span
                        aria-hidden="true"
                        style={{ backgroundColor: seg.cor }}
                        className="size-2.5 shrink-0 rounded-full print:size-2"
                      />
                      <span className="truncate font-medium text-foreground">
                        {seg.especie}
                      </span>
                    </span>

                    <span className="shrink-0 tabular-nums text-muted-foreground">
                      <strong className="font-semibold text-foreground">
                        {seg.quantidade}
                      </strong>{" "}
                      ({seg.percentual}%)
                    </span>
                  </button>
                </li>
              ))
            )}
          </ul>
        </div>

        {/* Subcards: Em canteiros vs. Entorno */}
        <div className="grid grid-cols-2 gap-3 print:gap-2">
          <div className="rounded-lg border bg-muted/35 p-3 print:p-2">
            <div className="flex items-center justify-between gap-1 text-xs text-muted-foreground print:text-[11px]">
              <span>Em canteiros</span>
              <Fence className="size-3.5 shrink-0 text-primary" />
            </div>
            <p className="mt-1 text-lg font-bold tracking-tight tabular-nums text-foreground print:text-base">
              {emCanteiros}
            </p>
            <p className="text-[11px] text-muted-foreground print:text-[10px]">
              {percentualCanteiros}% do cultivo ativo
            </p>
          </div>

          <div className="rounded-lg border bg-muted/35 p-3 print:p-2">
            <div className="flex items-center justify-between gap-1 text-xs text-muted-foreground print:text-[11px]">
              <span>Entorno</span>
              <Trees className="size-3.5 shrink-0 text-primary" />
            </div>
            <p className="mt-1 text-lg font-bold tracking-tight tabular-nums text-foreground print:text-base">
              {entorno}
            </p>
            <p className="text-[11px] text-muted-foreground print:text-[10px]">
              {percentualEntorno}% fora de canteiros
            </p>
          </div>
        </div>
      </CardContent>
    </Card>
  );
}