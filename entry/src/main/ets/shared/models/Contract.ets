// 本文件由 harmonyos-api-gen 生成，禁手改；regen 先删后写（幂等字节级，无时间戳）。

import { ContractStatus } from './ContractStatus';

export interface Contract {
  id: string;
  tenantId: string;
  contractCode: string;
  clientUnit: string;
  clientUnitI18n?: Map<string, string>;
  projectName: string;
  projectNameI18n?: Map<string, string>;
  projectLocation?: string;
  projectLocationI18n?: Map<string, string>;
  constructionUnit: string;
  constructionUnitI18n?: Map<string, string>;
  inspectionSpecialtyCode?: string;
  buildingUnit?: string;
  buildingUnitI18n?: Map<string, string>;
  supervisorUnit?: string;
  supervisorUnitI18n?: Map<string, string>;
  inspectionPerson?: string;
  inspectionPersonI18n?: Map<string, string>;
  inspectionPhone?: string;
  witnessUnit: string;
  witnessUnitI18n?: Map<string, string>;
  witness: string;
  witnessI18n?: Map<string, string>;
  witnessPhone?: string;
  contactPerson?: string;
  contactPersonI18n?: Map<string, string>;
  contactPhone?: string;
  entrustedDate?: string;
  status: ContractStatus;
  createdAt: string;
  updatedAt: string;
}
