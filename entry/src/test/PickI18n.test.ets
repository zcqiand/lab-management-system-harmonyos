// pickI18n 纯函数契约钉面（refdata-i18n Task 13，镜像 react 正典 pick-i18n 回退语义）。
// 工程设施测试，`// fn:` 锚点留空（挂假 ID 会在 L5 悬空）。
import { describe, it, expect } from '@ohos/hypium';
import { Locale } from '../main/ets/i18n/Messages';
import { pickI18n } from '../main/ets/i18n/PickI18n';

const I18N: Map<string, string> = new Map<string, string>([
  ['en', 'Concrete compressive strength'],
  ['ja', 'コンクリート強度']
]);

export const pickI18nSuite = (): void => {
  describe('pickI18n', () => {
    it('locale 键命中返回译文', 0, () => {
      expect(pickI18n('混凝土抗压强度', I18N, 'en' as Locale))
        .assertEqual('Concrete compressive strength');
      expect(pickI18n('混凝土抗压强度', I18N, 'ja' as Locale))
        .assertEqual('コンクリート強度');
    });
    it('缺键回退基列不跨语言', 0, () => {
      // zh-CN 不在孪生键内 → 基列；de 未灌译文 → 基列（不回退 en）
      expect(pickI18n('混凝土抗压强度', I18N, 'zh-CN' as Locale))
        .assertEqual('混凝土抗压强度');
      expect(pickI18n('混凝土抗压强度', I18N, 'de' as Locale))
        .assertEqual('混凝土抗压强度');
    });
    it('undefined 孪生表/未知 locale 回退基列', 0, () => {
      expect(pickI18n('基列值', undefined, 'en' as Locale)).assertEqual('基列值');
      expect(pickI18n('基列值', I18N, 'es' as Locale)).assertEqual('基列值');
    });
    it('空孪生表回退基列', 0, () => {
      expect(pickI18n('基列值', new Map<string, string>(), 'en' as Locale))
        .assertEqual('基列值');
    });
  });
};
