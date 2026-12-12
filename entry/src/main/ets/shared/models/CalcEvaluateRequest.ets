// 本文件由 harmonyos-api-gen 生成，禁手改；regen 先删后写（幂等字节级，无时间戳）。

import { CalcSampleContext } from './CalcSampleContext';

export interface CalcEvaluateRequest {
  parameterCode: string;
  judgmentStandardCode: string;
  testingStandardCode?: string;
  contexts: Array<Map<string, number>>;
  sample?: CalcSampleContext;
}
