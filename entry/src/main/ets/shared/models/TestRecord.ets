// 本文件由 harmonyos-api-gen 生成，禁手改；regen 先删后写（幂等字节级，无时间戳）。

export interface TestRecord {
  id: string;
  tenantId: string;
  sampleId: string;
  parameterCode: string;
  standardCode?: string;
  ext: Map<string, string>;
  requirement: string;
  requirementI18n?: Map<string, string>;
  result: string;
  verdict?: string;
  createdAt: string;
  updatedAt: string;
}
