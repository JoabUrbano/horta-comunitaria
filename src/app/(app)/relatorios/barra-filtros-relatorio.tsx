"use client";

import { Loader2, RotateCcw } from "lucide-react";
import { usePathname, useRouter, useSearchParams } from "next/navigation";
import { useTransition } from "react";
import { Button } from "@/components/ui/button";
import { cn } from "@/lib/utils";
import type { FiltrosRelatorio, OpcoesFiltroRelatorio } from "@/types/relatorios";

interface BarraFiltrosRelatorioProps {
  filtrosAtivos: FiltrosRelatorio;
  opcoes: OpcoesFiltroRelatorio;
}

const VALORES_PADRAO = {
  periodo: "historico",
  canteiro: "todos",
  grupo: "todos",
} as const;

export function BarraFiltrosRelatorio({ filtrosAtivos, opcoes }: BarraFiltrosRelatorioProps) {
  const router = useRouter();
  const pathname = usePathname();
  const searchParams = useSearchParams();
  const [atualizando, iniciarTransicao] = useTransition();

  const temFiltrosAtivos =
    filtrosAtivos.periodo !== VALORES_PADRAO.periodo ||
    filtrosAtivos.canteiroId !== VALORES_PADRAO.canteiro ||
    filtrosAtivos.grupoId !== VALORES_PADRAO.grupo;

  function atualizarParametro(chave: keyof typeof VALORES_PADRAO, valor: string) {
    const params = new URLSearchParams(searchParams.toString());

    if (!valor || valor === VALORES_PADRAO[chave]) {
      params.delete(chave);
    } else {
      params.set(chave, valor);
    }

    const query = params.toString();
    const destino = query ? `${pathname}?${query}` : pathname;

    iniciarTransicao(() => {
      router.replace(destino, { scroll: false });
    });
  }

  function limparFiltros() {
    if (!temFiltrosAtivos) return;

    iniciarTransicao(() => {
      router.replace(pathname, { scroll: false });
    });
  }

  const classeSelect = cn(
    "h-9 rounded-md border border-input bg-background px-3 text-sm text-foreground shadow-xs outline-none transition-colors",
    "focus-visible:border-ring focus-visible:ring-[3px] focus-visible:ring-ring/50",
    "disabled:cursor-not-allowed disabled:opacity-60"
  );

  return (
    <section
      aria-label="Filtros do relatório"
      aria-busy={atualizando}
      className="space-y-1.5"
    >
      <div className="flex flex-wrap items-center gap-3">
        <select
          name="periodo"
          value={filtrosAtivos.periodo}
          onChange={(e) => atualizarParametro("periodo", e.target.value)}
          disabled={atualizando}
          aria-label="Período"
          className={classeSelect}
        >
          {opcoes.periodos.map((opcao) => (
            <option key={opcao.valor} value={opcao.valor}>
              Período: {opcao.rotulo}
            </option>
          ))}
        </select>

        <select
          name="canteiro"
          value={filtrosAtivos.canteiroId}
          onChange={(e) => atualizarParametro("canteiro", e.target.value)}
          disabled={atualizando}
          aria-label="Canteiro"
          className={classeSelect}
        >
          {opcoes.canteiros.map((opcao) => (
            <option key={opcao.valor} value={opcao.valor}>
              Canteiro: {opcao.rotulo}
            </option>
          ))}
        </select>

        <select
          name="grupo"
          value={filtrosAtivos.grupoId}
          onChange={(e) => atualizarParametro("grupo", e.target.value)}
          disabled={atualizando}
          aria-label="Grupo"
          className={classeSelect}
        >
          {opcoes.grupos.map((opcao) => (
            <option key={opcao.valor} value={opcao.valor}>
              Grupo: {opcao.rotulo}
            </option>
          ))}
        </select>

        <Button
          type="button"
          variant="ghost"
          size="sm"
          onClick={limparFiltros}
          disabled={!temFiltrosAtivos || atualizando}
          className={cn(
            "h-9 gap-1.5 px-2.5 text-xs font-medium",
            temFiltrosAtivos
              ? "text-primary hover:bg-primary/10 hover:text-primary"
              : "text-muted-foreground"
          )}
        >
          {atualizando ? (
            <Loader2 className="size-3.5 animate-spin" />
          ) : (
            <RotateCcw className="size-3.5" />
          )}
          Limpar filtros
        </Button>
      </div>

      <p className="text-xs text-muted-foreground">
        Canteiro inclui a opção &quot;Fora de canteiros (entorno)&quot;
      </p>
    </section>
  );
}