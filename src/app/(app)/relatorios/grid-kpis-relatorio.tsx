import { Card, CardContent } from "@/components/ui/card";
import { Separator } from "@/components/ui/separator";
import { cn } from "@/lib/utils";
import type { KpiRelatorio, KpisRelatorio, TomDestaqueKpi } from "@/types/relatorios";

interface GridKpisRelatorioProps {
  kpis: KpisRelatorio;
}

interface DefinicaoCartaoKpi {
  chave: keyof KpisRelatorio;
  titulo: string;
}

const CARTOES_KPI: DefinicaoCartaoKpi[] = [
  { chave: "colheitaTotal", titulo: "Colheita Total" },
  { chave: "biodiversidadeAtiva", titulo: "Biodiversidade Ativa" },
  { chave: "mudasDistribuidas", titulo: "Mudas Distribuídas" },
  { chave: "sanidadeVegetal", titulo: "Sanidade Vegetal" },
];

function resolverTomDestaque(kpi: KpiRelatorio): TomDestaqueKpi {
  if (kpi.tomDestaque) {
    return kpi.tomDestaque;
  }
  if (typeof kpi.variacaoPercentual === "number") {
    if (kpi.variacaoPercentual > 0) return "positivo";
    if (kpi.variacaoPercentual < 0) return "negativo";
    return "neutro";
  }
  if (kpi.detalheDestaque.startsWith("-")) {
    return "negativo";
  }
  if (kpi.detalheDestaque.startsWith("+")) {
    return "positivo";
  }
  return "positivo";
}

export function GridKpisRelatorio({ kpis }: GridKpisRelatorioProps) {
  return (
    <section
      aria-label="Indicadores principais"
      className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4 print:grid-cols-4 print:gap-3"
    >
      {CARTOES_KPI.map(({ chave, titulo }) => {
        const dados = kpis[chave];
        const tom = resolverTomDestaque(dados);

        return (
          <Card
            key={chave}
            className="justify-between gap-3 py-5 shadow-xs print:py-3.5"
          >
            <CardContent className="space-y-1 px-5 print:px-3.5">
              <p className="text-xs font-medium text-muted-foreground">{titulo}</p>

              <p className="text-2xl font-bold tracking-tight tabular-nums text-foreground print:text-xl">
                {dados.valorPrincipal}
              </p>

              <p className="text-xs text-muted-foreground">{dados.subtitulo}</p>

              <p
                className={cn(
                  "pt-1 text-xs font-medium",
                  tom === "positivo" && "text-primary",
                  tom === "negativo" && "text-destructive",
                  tom === "neutro" && "font-normal text-muted-foreground"
                )}
              >
                {dados.detalheDestaque}
              </p>
            </CardContent>

            <div className="px-5 print:px-3.5">
              <Separator className="mb-2" />
              <p
                className="text-[11px] text-muted-foreground"
                title={`Fonte: ${dados.rodapeFonte}`}
              >
                {dados.rodapeFonte}
              </p>
            </div>
          </Card>
        );
      })}
    </section>
  );
}