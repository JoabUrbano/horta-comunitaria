"use client";

import { Search, X } from "lucide-react";
import { useId, useMemo, useState } from "react";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Input } from "@/components/ui/input";
import { Separator } from "@/components/ui/separator";
import { cn } from "@/lib/utils";
import type {
  ConsolidadoCanteiroLinha,
  ConsolidadoEspecieLinha,
  ConsolidadoGrupoLinha,
  RelatorioInstitucionalDTO,
} from "@/types/relatorios";

type AbaConsolidado = "canteiro" | "especie" | "grupo";

interface ConsolidadoInstitucionalProps {
  consolidado: RelatorioInstitucionalDTO["consolidado"];
}

const ABAS: Array<{ id: AbaConsolidado; rotulo: string }> = [
  { id: "canteiro", rotulo: "Por Canteiro" },
  { id: "especie", rotulo: "Por Espécie" },
  { id: "grupo", rotulo: "Por Grupo" },
];

function normalizarTexto(texto: string): string {
  return texto
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .trim();
}

function formatarDecimal(valor: number | null, casas: number): string {
  if (valor === null) return "—";
  return valor.toFixed(casas).replace(".", ",");
}

function TabelaPorCanteiro({
  linhas,
}: {
  linhas: ConsolidadoCanteiroLinha[];
}) {
  return (
    <div className="overflow-x-auto">
      <table className="w-full text-left text-sm">
        <thead>
          <tr className="border-b text-xs text-muted-foreground">
            <th className="pb-2.5 font-medium">Canteiro</th>
            <th className="pb-2.5 font-medium">Grupo Responsável</th>
            <th className="pb-2.5 text-right font-medium">Área (m²)</th>
            <th className="pb-2.5 text-right font-medium">Plantas</th>
            <th className="pb-2.5 text-right font-medium">Colheita (kg)</th>
            <th className="pb-2.5 text-right font-medium">Sanidade (%)</th>
          </tr>
        </thead>
        <tbody className="divide-y">
          {linhas.length === 0 ? (
            <tr>
              <td
                colSpan={6}
                className="py-6 text-center text-sm text-muted-foreground"
              >
                Nenhum canteiro encontrado para o filtro ou termo buscado.
              </td>
            </tr>
          ) : (
            linhas.map((linha) => (
              <tr
                key={
                  linha.canteiroId !== null
                    ? String(linha.canteiroId)
                    : "entorno"
                }
              >
                <td className="py-2.5 font-medium text-foreground">
                  {linha.canteiro}
                </td>
                <td className="py-2.5 text-muted-foreground">
                  {linha.grupoResponsavel}
                </td>
                <td className="py-2.5 text-right tabular-nums text-muted-foreground">
                  {formatarDecimal(linha.areaM2, 2)}
                </td>
                <td className="py-2.5 text-right tabular-nums">
                  {linha.plantas}
                </td>
                <td className="py-2.5 text-right tabular-nums text-muted-foreground">
                  {formatarDecimal(linha.colheitaKg, 1)}
                </td>
                <td className="py-2.5 text-right tabular-nums">
                  {formatarDecimal(linha.sanidadePercentual, 1)}%
                </td>
              </tr>
            ))
          )}
        </tbody>
      </table>
    </div>
  );
}

function TabelaPorEspecie({
  linhas,
}: {
  linhas: ConsolidadoEspecieLinha[];
}) {
  return (
    <div className="overflow-x-auto">
      <table className="w-full text-left text-sm">
        <thead>
          <tr className="border-b text-xs text-muted-foreground">
            <th className="pb-2.5 font-medium">Espécie</th>
            <th className="pb-2.5 font-medium">Tipo</th>
            <th className="pb-2.5 font-medium">Origem</th>
            <th className="pb-2.5 text-right font-medium">Qtd. Plantas</th>
            <th className="pb-2.5 text-right font-medium">Sanidade (%)</th>
            <th className="pb-2.5 text-right font-medium">
              Mudas Distribuídas
            </th>
          </tr>
        </thead>
        <tbody className="divide-y">
          {linhas.length === 0 ? (
            <tr>
              <td
                colSpan={6}
                className="py-6 text-center text-sm text-muted-foreground"
              >
                Nenhuma espécie encontrada para o filtro ou termo buscado.
              </td>
            </tr>
          ) : (
            linhas.map((linha) => (
              <tr key={linha.especieId}>
                <td className="py-2.5 font-medium text-foreground">
                  {linha.especie}
                </td>
                <td className="py-2.5 text-muted-foreground">{linha.tipo}</td>
                <td className="py-2.5 text-muted-foreground">{linha.origem}</td>
                <td className="py-2.5 text-right tabular-nums">
                  {linha.quantidadePlantas}
                </td>
                <td className="py-2.5 text-right tabular-nums">
                  {formatarDecimal(linha.sanidadePercentual, 1)}%
                </td>
                <td className="py-2.5 text-right tabular-nums text-muted-foreground">
                  {linha.mudasDistribuidas !== null
                    ? linha.mudasDistribuidas
                    : "—"}
                </td>
              </tr>
            ))
          )}
        </tbody>
      </table>
    </div>
  );
}

function TabelaPorGrupo({ linhas }: { linhas: ConsolidadoGrupoLinha[] }) {
  return (
    <div className="overflow-x-auto">
      <table className="w-full text-left text-sm">
        <thead>
          <tr className="border-b text-xs text-muted-foreground">
            <th className="pb-2.5 font-medium">Grupo</th>
            <th className="pb-2.5 font-medium">Canteiro</th>
            <th className="pb-2.5 text-right font-medium">Integrantes</th>
            <th className="pb-2.5 text-right font-medium">
              Plantas sob Cuidado
            </th>
            <th className="pb-2.5 text-right font-medium">Sanidade (%)</th>
          </tr>
        </thead>
        <tbody className="divide-y">
          {linhas.length === 0 ? (
            <tr>
              <td
                colSpan={5}
                className="py-6 text-center text-sm text-muted-foreground"
              >
                Nenhum grupo encontrado para o filtro ou termo buscado.
              </td>
            </tr>
          ) : (
            linhas.map((linha) => (
              <tr key={linha.grupoId}>
                <td className="py-2.5 font-medium text-foreground">
                  {linha.grupo}
                </td>
                <td className="py-2.5 text-muted-foreground">
                  {linha.canteiro}
                </td>
                <td className="py-2.5 text-right tabular-nums">
                  {linha.integrantes}
                </td>
                <td className="py-2.5 text-right tabular-nums">
                  {linha.plantasSobCuidado}
                </td>
                <td className="py-2.5 text-right tabular-nums">
                  {formatarDecimal(linha.sanidadePercentual, 1)}%
                </td>
              </tr>
            ))
          )}
        </tbody>
      </table>
    </div>
  );
}

export function ConsolidadoInstitucional({
  consolidado,
}: ConsolidadoInstitucionalProps) {
  const [abaAtiva, setAbaAtiva] = useState<AbaConsolidado>("canteiro");
  const [busca, setBusca] = useState("");
  const baseId = useId();

  const termoNormalizado = normalizarTexto(busca);

  const canteirosFiltrados = useMemo(() => {
    if (!termoNormalizado) return consolidado.porCanteiro;
    return consolidado.porCanteiro.filter(
      (linha) =>
        normalizarTexto(linha.canteiro).includes(termoNormalizado) ||
        normalizarTexto(linha.grupoResponsavel).includes(termoNormalizado)
    );
  }, [consolidado.porCanteiro, termoNormalizado]);

  const especiesFiltradas = useMemo(() => {
    if (!termoNormalizado) return consolidado.porEspecie;
    return consolidado.porEspecie.filter(
      (linha) =>
        normalizarTexto(linha.especie).includes(termoNormalizado) ||
        normalizarTexto(linha.tipo).includes(termoNormalizado) ||
        normalizarTexto(linha.origem).includes(termoNormalizado)
    );
  }, [consolidado.porEspecie, termoNormalizado]);

  const gruposFiltrados = useMemo(() => {
    if (!termoNormalizado) return consolidado.porGrupo;
    return consolidado.porGrupo.filter(
      (linha) =>
        normalizarTexto(linha.grupo).includes(termoNormalizado) ||
        normalizarTexto(linha.canteiro).includes(termoNormalizado)
    );
  }, [consolidado.porGrupo, termoNormalizado]);

  return (
    <Card className="gap-4 py-5 shadow-xs">
      <CardHeader className="space-y-3 px-5">
        <div className="flex flex-wrap items-baseline gap-3">
          <CardTitle className="text-base">Consolidado Institucional</CardTitle>
          <CardDescription className="text-xs">
            Histórico e exemplo operacional fictício
          </CardDescription>
        </div>

        <div className="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
          <div
            role="tablist"
            aria-label="Agrupamento do consolidado institucional"
            className="inline-flex w-fit flex-wrap items-center gap-1 rounded-lg bg-muted p-1"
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
                  onClick={() => setAbaAtiva(aba.id)}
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

          <div className="relative w-full sm:w-64">
            <Search
              className="pointer-events-none absolute top-1/2 left-2.5 size-3.5 -translate-y-1/2 text-muted-foreground"
              aria-hidden="true"
            />
            <Input
              type="search"
              value={busca}
              onChange={(e) => setBusca(e.target.value)}
              placeholder="Buscar na tabela..."
              aria-label="Buscar na tabela do consolidado institucional"
              className="h-8 pr-7 pl-8 text-xs"
            />
            {busca.length > 0 && (
              <button
                type="button"
                onClick={() => setBusca("")}
                aria-label="Limpar busca na tabela"
                className="absolute top-1/2 right-2 -translate-y-1/2 text-muted-foreground hover:text-foreground"
              >
                <X className="size-3.5" />
              </button>
            )}
          </div>
        </div>
      </CardHeader>

      <CardContent
        id={`${baseId}-panel`}
        role="tabpanel"
        aria-labelledby={`${baseId}-tab-${abaAtiva}`}
        className="space-y-5 px-5"
      >
        {abaAtiva === "canteiro" && (
          <>
            <TabelaPorCanteiro linhas={canteirosFiltrados} />

            <div className="space-y-0.5 text-xs text-muted-foreground">
              <p>
                — = não informado ou sem vínculo. A colheita histórica não
                possui vinculação a canteiros.
              </p>
              <p>
                Valores por canteiro disponíveis somente para novos registros
                com vínculo; áreas permanecem —.
              </p>
            </div>

            <Separator />

            <section
              aria-label="Visão complementar por espécie"
              className="space-y-3"
            >
              <h3 className="text-xs font-semibold text-foreground">
                Por Espécie · visão complementar
              </h3>

              <TabelaPorEspecie linhas={especiesFiltradas} />

              <div className="space-y-0.5 text-xs text-muted-foreground">
                <p>
                  Tipos, origens e quantidades do recorte operacional são
                  demonstrativos • colheita histórica sem vínculo encapsulada.
                </p>
                <p>
                  Fontes: Banco V1 + Mudas_por_especie • sanidade = plantas sem
                  praga ativa / total de plantas.
                </p>
              </div>
            </section>
          </>
        )}

        {abaAtiva === "especie" && (
          <>
            <TabelaPorEspecie linhas={especiesFiltradas} />

            <div className="space-y-0.5 text-xs text-muted-foreground">
              <p>
                Tipos, origens e quantidades do recorte operacional são
                demonstrativos • colheita histórica sem vínculo encapsulada.
              </p>
              <p>
                Fontes: Banco V1 + Mudas_por_especie • sanidade = plantas sem
                praga ativa / total de plantas.
              </p>
            </div>
          </>
        )}

        {abaAtiva === "grupo" && (
          <>
            <TabelaPorGrupo linhas={gruposFiltrados} />

            <p className="text-xs text-muted-foreground">
              Contagens agregadas por grupo • dados individuais de integrantes
              não são exibidos.
            </p>
          </>
        )}
      </CardContent>
    </Card>
  );
}