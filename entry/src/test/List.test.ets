// Hypium 本地单测入口：suite 聚合。锚点适配器（scripts/trace-test.mjs）扫
// entry/src/test 全部 it(...)，本文件只做装配。
import { fnSuite, sessionSuite } from './Fn.test';
import { contractCreateSuite, contractUpdateSuite, contractDeleteSuite } from './Biz.test';
import { i18nSuite } from './I18n.test';
import { pickI18nSuite } from './PickI18n.test';

export default function testsuite(): void {
  fnSuite();
  sessionSuite();
  contractCreateSuite();
  contractUpdateSuite();
  contractDeleteSuite();
  i18nSuite();
  pickI18nSuite();
}
