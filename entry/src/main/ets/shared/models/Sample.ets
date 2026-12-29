// 本文件由 harmonyos-api-gen 生成，禁手改；regen 先删后写（幂等字节级，无时间戳）。

export interface Sample {
  id: string;
  tenantId: string;
  receiptId: string;
  sampleCode: string;
  sampleName?: string;
  sampleNameI18n?: Map<string, string>;
  model?: string;
  specification?: string;
  specificationI18n?: Map<string, string>;
  grade?: string;
  brand?: string;
  manufacturer?: string;
  manufacturerI18n?: Map<string, string>;
  structuralPart?: string;
  structuralPartI18n?: Map<string, string>;
  representQuantity?: string;
  representQuantityI18n?: Map<string, string>;
  sampleQuantity?: string;
  sampleQuantityI18n?: Map<string, string>;
  batchNumber?: string;
  supplyUnit?: string;
  supplyUnitI18n?: Map<string, string>;
  arrivalDate?: string;
  samplingDate?: string;
  ext: Map<string, string>;
  remark?: string;
  createdAt: string;
  updatedAt: string;
}
