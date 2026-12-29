// 本文件由 harmonyos-api-gen 生成，禁手改；regen 先删后写（幂等字节级，无时间戳）。

export interface InspectionSpecialty {
  code: string;
  officialNo: string;
  name: string;
  nameI18n?: Map<string, string>;
  isOfficial: boolean;
  enabled: boolean;
  sortOrder: number;
  createdAt: string;
  updatedAt: string;
}
