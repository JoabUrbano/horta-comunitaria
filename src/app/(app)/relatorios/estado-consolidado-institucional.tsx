"use client";

import {
  createContext,
  useContext,
  useMemo,
  useState,
  type Dispatch,
  type ReactNode,
  type SetStateAction,
} from "react";
import type { TabelaAtivaConsolidadoCSV } from "@/lib/relatorios/export-csv";
import type { RelatorioInstitucionalDTO } from "@/types/relatorios";

export const ABAS_CONSOLIDADO = [
  { id: "canteiro", rotulo: "Por Canteiro" },
  { id: "especie", rotulo: "Por Espécie" },
  { id: "grupo", rotulo: "Por Grupo" },
] as const;

export type AbaConsolidado = (typeof ABAS_CONSOLIDADO)[number]["id"];

type ConsolidadoDTO = RelatorioInstitucionalDTO["consolidado"];

interface EstadoConsolidadoInstitucional {
  abaAtiva: AbaConsolidado;
  definirAbaAtiva: Dispatch<SetStateAction<AbaConsolidado>>;
  busca: string;
  definirBusca: Dispatch<SetStateAction<string>>;
  tabelasFiltradas: ConsolidadoDTO;
  tabelaAtiva: TabelaAtivaConsolidadoCSV;
}

const ContextoConsolidado =
  createContext<EstadoConsolidadoInstitucional | null>(null);

function normalizarTexto(texto: string): string {
  return texto
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .trim();
}

export function ProvedorEstadoConsolidadoInstitucional({
  consolidado,
  children,
}: {
  consolidado: ConsolidadoDTO;
  children: ReactNode;
}) {
  const [abaAtiva, definirAbaAtiva] = useState<AbaConsolidado>("canteiro");
  const [busca, definirBusca] = useState("");

  const tabelasFiltradas = useMemo(() => {
    const termo = normalizarTexto(busca);
    if (!termo) return consolidado;

    return {
      porCanteiro: consolidado.porCanteiro.filter(
        (linha) =>
          normalizarTexto(linha.canteiro).includes(termo) ||
          normalizarTexto(linha.grupoResponsavel).includes(termo)
      ),
      porEspecie: consolidado.porEspecie.filter(
        (linha) =>
          normalizarTexto(linha.especie).includes(termo) ||
          normalizarTexto(linha.tipo).includes(termo) ||
          normalizarTexto(linha.origem).includes(termo)
      ),
      porGrupo: consolidado.porGrupo.filter(
        (linha) =>
          normalizarTexto(linha.grupo).includes(termo) ||
          normalizarTexto(linha.canteiro).includes(termo)
      ),
    };
  }, [busca, consolidado]);

  const tabelaAtiva = useMemo<TabelaAtivaConsolidadoCSV>(() => {
    switch (abaAtiva) {
      case "canteiro":
        return { tipo: "canteiro", linhas: tabelasFiltradas.porCanteiro };
      case "especie":
        return { tipo: "especie", linhas: tabelasFiltradas.porEspecie };
      case "grupo":
        return { tipo: "grupo", linhas: tabelasFiltradas.porGrupo };
    }
  }, [abaAtiva, tabelasFiltradas]);

  const valor = useMemo(
    () => ({
      abaAtiva,
      definirAbaAtiva,
      busca,
      definirBusca,
      tabelasFiltradas,
      tabelaAtiva,
    }),
    [abaAtiva, busca, tabelasFiltradas, tabelaAtiva]
  );

  return (
    <ContextoConsolidado.Provider value={valor}>
      {children}
    </ContextoConsolidado.Provider>
  );
}

export function useEstadoConsolidadoInstitucional() {
  const estado = useContext(ContextoConsolidado);
  if (!estado) {
    throw new Error(
      "useEstadoConsolidadoInstitucional deve ser usado dentro do provedor."
    );
  }
  return estado;
}
