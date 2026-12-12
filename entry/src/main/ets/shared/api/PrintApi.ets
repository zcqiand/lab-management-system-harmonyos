// 本文件由 harmonyos-api-gen 生成，禁手改；regen 先删后写（幂等字节级，无时间戳）。

import { ApiClient, RequestOptions } from 'harmonyos-api-runtime';
import { PrintListPrintTemplatesResponse } from '../models/PrintListPrintTemplatesResponse';
import { PrintRenderRequest } from '../models/PrintRenderRequest';
import { PrintTemplateSchema } from '../models/PrintTemplateSchema';

export class PrintApi {
  private client: ApiClient;

  constructor(client: ApiClient) {
    this.client = client;
  }

  getPrintTemplateSchema(code: string): Promise<PrintTemplateSchema> {
    let options: RequestOptions = { method: 'GET', path: `/api/print/templates/${code}/schema` };
    return this.client.request<PrintTemplateSchema>(options);
  }

  listPrintTemplates(): Promise<PrintListPrintTemplatesResponse> {
    let options: RequestOptions = { method: 'GET', path: `/api/print/templates` };
    return this.client.request<PrintListPrintTemplatesResponse>(options);
  }

  renderPrint(req: PrintRenderRequest): Promise<void> {
    let options: RequestOptions = { method: 'POST', path: `/api/print/render`, body: req };
    return this.client.requestVoid(options);
  }
}
