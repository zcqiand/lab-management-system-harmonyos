// 本文件由 harmonyos-api-gen 生成，禁手改；regen 先删后写（幂等字节级，无时间戳）。

import { ApiClient, RequestOptions } from 'harmonyos-api-runtime';
import { CreateReportNameInterfaceRequest } from '../models/CreateReportNameInterfaceRequest';
import { ReportNameInterface } from '../models/ReportNameInterface';
import { ReportNameInterfaceLink } from '../models/ReportNameInterfaceLink';
import { ReportNameInterfacesListReportNameInterfaceLinksResponse } from '../models/ReportNameInterfacesListReportNameInterfaceLinksResponse';
import { ReportNameInterfacesListReportNameInterfacesResponse } from '../models/ReportNameInterfacesListReportNameInterfacesResponse';
import { ReportNameInterfacesUnlinkReportNameInterfaceRequest } from '../models/ReportNameInterfacesUnlinkReportNameInterfaceRequest';
import { UpdateReportNameInterfaceRequest } from '../models/UpdateReportNameInterfaceRequest';

export class ReportNameInterfacesApi {
  private client: ApiClient;

  constructor(client: ApiClient) {
    this.client = client;
  }

  createReportNameInterface(req: CreateReportNameInterfaceRequest): Promise<ReportNameInterface> {
    let options: RequestOptions = { method: 'POST', path: `/api/report-name-interfaces`, body: req };
    return this.client.request<ReportNameInterface>(options);
  }

  deleteReportNameInterface(code: string): Promise<void> {
    let options: RequestOptions = { method: 'DELETE', path: `/api/report-name-interfaces/${code}` };
    return this.client.requestVoid(options);
  }

  getReportNameInterface(code: string): Promise<ReportNameInterface> {
    let options: RequestOptions = { method: 'GET', path: `/api/report-name-interfaces/${code}` };
    return this.client.request<ReportNameInterface>(options);
  }

  linkReportNameInterface(req: ReportNameInterfaceLink): Promise<void> {
    let options: RequestOptions = { method: 'POST', path: `/api/report-name-interfaces/links`, body: req };
    return this.client.requestVoid(options);
  }

  listReportNameInterfaceLinks(reportNameCode?: string, reportNameInterfaceCode?: string): Promise<ReportNameInterfacesListReportNameInterfaceLinksResponse> {
    let query: Map<string, string> = new Map<string, string>();
    if (reportNameCode !== undefined) {
      query.set('reportNameCode', String(reportNameCode));
    }
    if (reportNameInterfaceCode !== undefined) {
      query.set('reportNameInterfaceCode', String(reportNameInterfaceCode));
    }
    let options: RequestOptions = { method: 'GET', path: `/api/report-name-interfaces/links`, query: query };
    return this.client.request<ReportNameInterfacesListReportNameInterfaceLinksResponse>(options);
  }

  listReportNameInterfaces(page?: number, pageSize?: number, keyword?: string): Promise<ReportNameInterfacesListReportNameInterfacesResponse> {
    let query: Map<string, string> = new Map<string, string>();
    if (page !== undefined) {
      query.set('page', String(page));
    }
    if (pageSize !== undefined) {
      query.set('pageSize', String(pageSize));
    }
    if (keyword !== undefined) {
      query.set('keyword', String(keyword));
    }
    let options: RequestOptions = { method: 'GET', path: `/api/report-name-interfaces`, query: query };
    return this.client.request<ReportNameInterfacesListReportNameInterfacesResponse>(options);
  }

  unlinkReportNameInterface(req: ReportNameInterfacesUnlinkReportNameInterfaceRequest): Promise<void> {
    let options: RequestOptions = { method: 'DELETE', path: `/api/report-name-interfaces/links`, body: req };
    return this.client.requestVoid(options);
  }

  updateReportNameInterface(code: string, req: UpdateReportNameInterfaceRequest): Promise<ReportNameInterface> {
    let options: RequestOptions = { method: 'PUT', path: `/api/report-name-interfaces/${code}`, body: req };
    return this.client.request<ReportNameInterface>(options);
  }
}
