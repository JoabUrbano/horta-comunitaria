export type FonteDadosRelatorio = "mock" | "supabase" | "hibrido";

export type TomDestaqueKpi = "positivo" | "negativo" | "neutro";

export interface FiltrosRelatorio {
  periodo: string;
  canteiroId: string;
  grupoId: string;
}

export interface OpcaoFiltro {
  valor: string;
  rotulo: string;
}

export interface OpcoesFiltroRelatorio {
  periodos: OpcaoFiltro[];
  canteiros: OpcaoFiltro[];
  grupos: OpcaoFiltro[];
}

export interface KpiRelatorio {
  valorPrincipal: string;
  subtitulo: string;
  detalheDestaque: string;
  tomDestaque?: TomDestaqueKpi;
  variacaoPercentual?: number | null;
  rodapeFonte: string;
}

export interface KpisRelatorio {
  colheitaTotal: KpiRelatorio;
  biodiversidadeAtiva: KpiRelatorio;
  mudasDistribuidas: KpiRelatorio;
  sanidadeVegetal: KpiRelatorio;
}

export interface ProducaoSemestralItem {
  semestre: string;
  colheitaKg: number;
  registrosRetirada: number;
}

export interface CultivoPorEspecieItem {
  especie: string;
  quantidade: number;
  percentual: number;
}

export interface CultivoAtivoResumo {
  totalPlantas: number;
  emCanteiros: number;
  entorno: number;
  distribuicao: CultivoPorEspecieItem[];
}

export interface DistribuicaoPesoItem {
  categoria: string;
  pesoKg: number;
}

export interface TopEspecieRetiradaItem {
  especie: string;
  retiradas: number;
  mudas: number;
}

export interface PragaOcorrenciaItem {
  praga: string;
  ativas: number;
  resolvidas: number;
}

export interface EficaciaPastaItem {
  pasta: string;
  resolvidas: number;
  tratadas: number;
  percentualEficacia: number;
}

export interface ManejoFitossanitarioResumo {
  pragas: PragaOcorrenciaItem[];
  totalAtivas: number;
  totalResolvidas: number;
  totalTratadas: number;
  totalMonitoradas: number;
  eficaciaPastas: EficaciaPastaItem[];
}

export interface EngajamentoGrupoItem {
  grupoId: number;
  grupo: string;
  integrantes: number;
  canteiros: number;
}

export interface EngajamentoZeladoriaResumo {
  grupos: EngajamentoGrupoItem[];
  canteirosSemResponsavel: string[];
  totalIntegrantes: number;
}

export interface ConsolidadoCanteiroLinha {
  canteiroId: number | null;
  canteiro: string;
  grupoResponsavel: string;
  areaM2: number | null;
  plantas: number;
  colheitaKg: number | null;
  sanidadePercentual: number;
}

export interface ConsolidadoEspecieLinha {
  especieId: number;
  especie: string;
  tipo: string;
  origem: string;
  quantidadePlantas: number;
  sanidadePercentual: number;
  mudasDistribuidas: number | null;
}

export interface ConsolidadoGrupoLinha {
  grupoId: number;
  grupo: string;
  canteiro: string;
  integrantes: number;
  plantasSobCuidado: number;
  sanidadePercentual: number;
}

export interface RelatorioInstitucionalDTO {
  metadados: {
    titulo: string;
    subtitulo: string;
    selo: string;
    avisoDemonstrativo: string;
    fonteAtual: FonteDadosRelatorio;
    geradoEm: string;
  };
  filtrosAtivos: FiltrosRelatorio;
  opcoesFiltro: OpcoesFiltroRelatorio;
  kpis: KpisRelatorio;
  producaoSemestral: {
    itens: ProducaoSemestralItem[];
    totalKg: number;
    totalRegistros: number;
  };
  cultivoAtivo: CultivoAtivoResumo;
  porPartePlanta: DistribuicaoPesoItem[];
  porDestino: DistribuicaoPesoItem[];
  topEspeciesRetiradas: {
    itens: TopEspecieRetiradaItem[];
    outrasRetiradas: number;
    outrasMudas: number;
    totalRetiradas: number;
    totalMudas: number;
    totalEspecies: number;
  };
  manejoFitossanitario: ManejoFitossanitarioResumo;
  engajamentoZeladoria: EngajamentoZeladoriaResumo;
  consolidado: {
    porCanteiro: ConsolidadoCanteiroLinha[];
    porEspecie: ConsolidadoEspecieLinha[];
    porGrupo: ConsolidadoGrupoLinha[];
  };
}