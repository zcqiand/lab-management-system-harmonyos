// 参考数据五语孪生取值单点工具（refdata-i18n Task 13，react pick-i18n 正典回退
// 语义同构）：孪生键命中当前 locale 即译文；未灌译文 / 孪生表为空 / locale 不在
// 键内 → 基列原样回退，不跨语言回退（zh-CN 不在孪生键内，天然走基列）。
import { Locale } from './Messages';

export function pickI18n(
  value: string,
  i18n: Map<string, string> | undefined | null,
  locale: Locale
): string {
  const hit = i18n?.get(locale);
  return hit !== undefined && hit !== null ? hit : value;
}
