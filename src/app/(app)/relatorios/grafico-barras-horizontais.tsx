import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Separator } from "@/components/ui/separator";
import { cn } from "@/lib/utils";
import type { DistribuicaoPesoItem } from "@/types/relatorios";

interface GraficoBarrasHorizontaisProps {
  titulo: string;
  subtitulo: string;
  itens: DistribuicaoPesoItem[];
  corBarra: string;
  rodapeObservacao?: string;
}

function formatarNumeroDecimal(valor: number): string {
  return valor.toFixed(1).replace(".", ",");
}

export function GraficoBarrasHorizontais({
  titulo,
  subtitulo,
  itens,
  corBarra,
  rodapeObservacao = "valores fictícios",
}: GraficoBarrasHorizontaisProps) {
  const totalKg = itens.reduce((acc, item) => acc + item.pesoKg, 0);
  const maiorValor = Math.max(0, ...itens.map((item) => item.pesoKg));

  return (
    <Card className="justify-between gap-4 py-5 shadow-xs print:py-4">
      <CardHeader className="space-y-1 px-5">
        <CardTitle className="text-base">{titulo}</CardTitle>
        <CardDescription className="text-xs">{subtitulo}</CardDescription>
      </CardHeader>

      <CardContent className="flex-1 px-5">
        {itens.length === 0 || maiorValor === 0 ? (
          <div className="flex h-48 items-center justify-center rounded-lg border border-dashed px-4 text-center text-sm text-muted-foreground">
            Sem dados para a combinação de filtros selecionada.
          </div>
        ) : (
          <div
            role="img"
            aria-label={`Gráfico de barras horizontais: ${titulo}`}
            className="space-y-2.5"
          >
            {itens.map((item) => {
              const larguraPercentual =
                item.pesoKg > 0
                  ? Math.max(
                      3,
                      Number(((item.pesoKg / maiorValor) * 100).toFixed(1))
                    )
                  : 0;

              return (
                <div
                  key={item.categoria}
                  className="group grid grid-cols-[minmax(6.75rem,7.75rem)_1fr_2.75rem] items-center gap-2.5 text-xs print:grid-cols-[minmax(4.75rem,5.5rem)_1fr_2.25rem] print:gap-1.5"
                >
                  <span
                    title={item.categoria}
                    className="truncate text-muted-foreground transition-colors group-hover:text-foreground"
                  >
                    {item.categoria}
                  </span>

                  <div className="h-2 w-full overflow-hidden rounded-full bg-muted/60">
                    <div
                      style={{
                        width: `${larguraPercentual}%`,
                        backgroundColor: corBarra,
                      }}
                     className={cn(
                      "h-full rounded-full opacity-90 transition-all duration-300 print:opacity-100",
                      "group-hover:opacity-100"
                    )}
                    />
                  </div>

                  <span className="text-right font-medium tabular-nums text-foreground">
                    {formatarNumeroDecimal(item.pesoKg)}
                  </span>
                </div>
              );
            })}
          </div>
        )}
      </CardContent>

      <div className="space-y-3">
        <Separator />
        <p className="px-5 text-xs text-muted-foreground">
          Total: {formatarNumeroDecimal(totalKg)} kg • {rodapeObservacao}
        </p>
      </div>
    </Card>
  );
}