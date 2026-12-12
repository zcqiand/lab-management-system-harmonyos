// 本文件由 harmonyos-api-gen 生成，禁手改；regen 先删后写（幂等字节级，无时间戳）。

import { CalcErrorCode } from './CalcErrorCode';

export interface CalcError {
  code: CalcErrorCode;
  position?: number;
  message: string;
  group?: number;
}
