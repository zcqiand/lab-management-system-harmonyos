// 本文件由 harmonyos-api-gen 生成，禁手改；regen 先删后写（幂等字节级，无时间戳）。

import { CalculationAlgorithmType } from './CalculationAlgorithmType';

export interface CalculationMethod {
  inspectionObjectCode: string;
  inspectionParameterCode: string;
  testingStandardCode?: string;
  algorithmType: CalculationAlgorithmType;
  formula?: string;
  conditions?: string;
  roundingRule?: string;
  roundingRuleI18n?: Map<string, string>;
  remark?: string;
  remarkI18n?: Map<string, string>;
  sortOrder: number;
  createdAt: string;
  updatedAt: string;
}
