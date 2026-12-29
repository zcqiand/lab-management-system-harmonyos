// 本文件由 harmonyos-api-gen 生成，禁手改；regen 先删后写（幂等字节级，无时间戳）。

export interface InspectionReportName {
  code: string;
  name: string;
  nameI18n?: Map<string, string>;
  fullName?: string;
  fullNameI18n?: Map<string, string>;
  templatePath?: string;
  summaryName?: string;
  summaryNameI18n?: Map<string, string>;
  description?: string;
  descriptionI18n?: Map<string, string>;
  sortOrder: number;
  createdAt: string;
  updatedAt: string;
}
