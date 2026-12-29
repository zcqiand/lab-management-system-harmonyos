// 六语内核工程设施测试（2026-12-27 多语言镜像波）：文案目录键集/占位符六语齐、
// 语言选择持久化自愈。工程设施测试，`// fn:` 锚点留空（挂假 ID 会在 L5 悬空）。
import { describe, it, expect } from '@ohos/hypium';
import {
  DEFAULT_LOCALE, LOCALES, Locale, localeForCode, messagesFor, translate
} from '../main/ets/i18n/Messages';
import { LocaleStore, LOCALE_STORAGE_KEY, MemoryKeyValueStorage } from '../main/ets/i18n/LocaleStore';

const ORDER: Locale[] = ['zh-CN', 'zh-TW', 'en', 'ja', 'de', 'es'];
const NAMES: string[] = ['简体中文', '繁體中文', 'English', '日本語', 'Deutsch', 'Español'];
const SUBMIT: string[] = ['登录', '登入', 'Sign in', 'ログイン', 'Anmelden', 'Iniciar sesión'];

function lookup(table: Map<string, string>, key: string): string {
  const value = table.get(key);
  return value !== undefined ? value : '';
}

function placeholders(template: string): string[] {
  const out: string[] = [];
  let i = 0;
  while (i < template.length) {
    const open = template.indexOf('{', i);
    if (open < 0) {
      break;
    }
    const close = template.indexOf('}', open + 1);
    if (close < 0) {
      break;
    }
    out.push(template.substring(open + 1, close));
    i = close + 1;
  }
  out.sort();
  return out;
}

export function i18nSuite(): void {
  describe('i18n_kernel', () => {
    // fn:
    it('six locales keep canonical order with native names', 0, () => {
      expect(LOCALES.length).assertEqual(6);
      for (let i = 0; i < ORDER.length; i++) {
        expect(LOCALES[i].locale).assertEqual(ORDER[i]);
        expect(LOCALES[i].displayName).assertEqual(NAMES[i]);
      }
      expect(DEFAULT_LOCALE).assertEqual('zh-CN');
      expect(localeForCode('fr')).assertNull();
      expect(localeForCode('JA')).assertNull();
      expect(localeForCode('ja') === 'ja').assertTrue();
    });
    // fn:
    it('every locale carries the same non-blank key set as zh-CN', 0, () => {
      const baseline = messagesFor(DEFAULT_LOCALE);
      for (let i = 0; i < LOCALES.length; i++) {
        const table = messagesFor(LOCALES[i].locale);
        expect(table.size).assertEqual(baseline.size);
        baseline.forEach((value: string, key: string) => {
          expect(table.has(key)).assertTrue();
          expect(lookup(table, key).trim() !== '').assertTrue();
        });
      }
    });
    // fn:
    it('every locale preserves placeholder set per key', 0, () => {
      const baseline = messagesFor(DEFAULT_LOCALE);
      for (let i = 0; i < LOCALES.length; i++) {
        const table = messagesFor(LOCALES[i].locale);
        baseline.forEach((template: string, key: string) => {
          const expected = placeholders(template);
          const actual = placeholders(lookup(table, key));
          expect(actual.length).assertEqual(expected.length);
          for (let j = 0; j < expected.length; j++) {
            expect(actual[j]).assertEqual(expected[j]);
          }
        });
      }
    });
    // fn:
    it('translate returns localized submit label for all six locales', 0, () => {
      for (let i = 0; i < LOCALES.length; i++) {
        expect(translate(LOCALES[i].locale, 'login.submit')).assertEqual(SUBMIT[i]);
      }
    });
    // fn:
    it('translate substitutes named parameters', 0, () => {
      const params = new Map<string, string>();
      params.set('label', 'Alpha');
      expect(translate('en', 'backend.switch.current', params))
        .assertEqual('Switch backend: Alpha ▾');
      expect(translate('zh-CN', 'backend.switch.current', params))
        .assertEqual('切换后端：Alpha ▾');
    });
    // fn:
    it('translate returns key for unknown message key', 0, () => {
      expect(translate('en', 'no.such.key')).assertEqual('no.such.key');
    });
  });
  describe('locale_store', () => {
    // fn:
    it('hydrate returns default without writing when storage empty', 0, () => {
      const storage = new MemoryKeyValueStorage();
      const store = new LocaleStore(storage);
      expect(store.hydrate()).assertEqual(DEFAULT_LOCALE);
      expect(storage.writes).assertEqual(0);
      expect(storage.removes).assertEqual(0);
    });
    // fn:
    it('select persists locale code under repo storage key', 0, () => {
      const storage = new MemoryKeyValueStorage();
      const store = new LocaleStore(storage);
      store.select('de');
      expect(storage.getString(LOCALE_STORAGE_KEY)).assertEqual('de');
      expect(store.hydrate()).assertEqual('de');
    });
    // fn:
    it('hydrate self-heals invalid stored code by removing it', 0, () => {
      const storage = new MemoryKeyValueStorage();
      storage.putString(LOCALE_STORAGE_KEY, 'fr');
      const store = new LocaleStore(storage);
      expect(store.hydrate()).assertEqual(DEFAULT_LOCALE);
      expect(storage.getString(LOCALE_STORAGE_KEY)).assertNull();
      expect(storage.removes).assertEqual(1);
    });
  });
}
