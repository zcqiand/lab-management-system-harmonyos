// 本文件由 harmonyos-api-gen 生成，禁手改；regen 先删后写（幂等字节级，无时间戳）。

import { ApiClient, RequestOptions } from 'harmonyos-api-runtime';
import { CalcEvaluateRequest } from '../models/CalcEvaluateRequest';
import { CalcEvaluationResult } from '../models/CalcEvaluationResult';

export class CalcApi {
  private client: ApiClient;

  constructor(client: ApiClient) {
    this.client = client;
  }

  evaluateCalc(req: CalcEvaluateRequest): Promise<CalcEvaluationResult> {
    let options: RequestOptions = { method: 'POST', path: `/api/calc/evaluate`, body: req };
    return this.client.request<CalcEvaluationResult>(options);
  }

  getCalcRecord(recordId: string): Promise<CalcEvaluationResult> {
    let options: RequestOptions = { method: 'GET', path: `/api/calc/records/${recordId}` };
    return this.client.request<CalcEvaluationResult>(options);
  }
}
